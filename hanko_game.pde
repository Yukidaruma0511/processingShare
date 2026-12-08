// マルハラ防止ゲーム「！ハンコ」 改良版 (Processing / Javaモード)
// 操作: ハンコ型コントローラーのボタン（シリアルで「1」を受信）で押印 / マウスX・Yで位置
// デバッグ用: スペースキーでも押印できる / Pキーで一時停止

import javax.sound.midi.*;
import processing.serial.*;

final String[] NORMAL = {
  "了解です", "お疲れ様です", "ありがとうございます", "いいですね", "承知しました",
  "明日もよろしくお願いします", "お誕生日おめでとう", "ランチ行きましょう",
  "資料とても助かりました", "ナイス提案です", "楽しみにしています", "おはようございます"
};
// 「！」を押してはいけない文
final String[] TRAP = {
  "誠に申し訳ございません", "心よりお詫び申し上げます", "ご冥福をお祈りいたします",
  "ご迷惑をおかけしました", "今回は不採用となりました", "祖父が亡くなりました",
  "すべて私の責任です", "謹んでお悔やみ申し上げます", "入院することになりました"
};

final int TITLE = 0, PLAY = 1, RESULT = 2;
final int LINE_Y = 90;          // 送信ライン
final int TIME_LIMIT = 60 * 60; // 60秒（60fps）
final float HIT_R = 52;         // 当たり判定の半径（旧34）
final int STAMP_HOLD = 22;      // 押印後、その場に留まるフレーム数

ArrayList<Msg> msgs = new ArrayList<Msg>();
int scene = TITLE;
int score, life, combo, frames, resultFrames;
int hiScore = 0;
boolean newRecord = false;
boolean paused = false;
int stampCount, passCount, spawned;
boolean lastWasTrap = false;
int pressAnim = 0;
String notice = "";
int noticeTime = 0;
boolean noticeGood = true;
String lastText = "";
String lastMiss = "";

// 演出用
ArrayList<Spark> sparks = new ArrayList<Spark>();
ArrayList<Pop> pops = new ArrayList<Pop>();
ArrayList<Ring> rings = new ArrayList<Ring>();
float shake = 0, flash = 0, comboScale = 1;
int flashColor;
float[][] lines = new float[60][3]; // x, y, 長さ
MidiChannel[] ch;
final int[] SCALE = {0, 2, 4, 7, 9};
final int FEVER = 8; // このコンボ数でフィーバー

// ---- Arduino（ハンコ型コントローラー）----
final int PORT_INDEX = 0;   // Serial.list() の何番目か（起動時にコンソールへ一覧を表示）
final int BAUD = 9600;      // Arduino側の Serial.begin() と合わせる
Serial port;
boolean stampRequest = false; // 「1」を受信したら true

void setup() {
  size(800, 600);
  frameRate(60);
  textFont(createFont("SansSerif", 48, true));
  noCursor();
  for (int i = 0; i < lines.length; i++) {
    lines[i] = new float[] { random(width), random(height), random(30, 120) };
  }
  try { // Java標準のMIDI音源（追加ライブラリ不要）
    Synthesizer synth = MidiSystem.getSynthesizer();
    synth.open();
    ch = synth.getChannels();
    ch[0].programChange(9);  // グロッケン
    ch[1].programChange(38); // 低音シンセ
  } catch (Exception e) {
    println("音は出ません: " + e);
  }

  // Arduinoとのシリアル接続
  println("--- シリアルポート一覧 ---");
  printArray(Serial.list());
  try {
    port = new Serial(this, Serial.list()[PORT_INDEX], BAUD);
    port.clear();
  } catch (Exception e) {
    println("Arduinoに接続できません（スペースキーで代用できます）: " + e);
  }
}

// 受信バッファを読み、「1」が来ていたら押印リクエストを立てる
void pollSerial() {
  if (port == null) return;
  while (port.available() > 0) {
    int c = port.read();
    if (c == '1') stampRequest = true;
  }
}

void note(int c, int n, int vel) {
  if (ch != null && ch[c] != null) ch[c].noteOn(n, vel);
}

boolean fever() {
  return scene == PLAY && combo >= FEVER;
}

int rainbow(float h) {
  colorMode(HSB, 360, 100, 100);
  int c = color(h % 360, 75, 100);
  colorMode(RGB, 255);
  return c;
}

void draw() {
  pollSerial();

  if (paused) { // 一時停止中は画面を止める。ハンコを押すと再開
    if (stampRequest) {
      stampRequest = false;
      setPause(false);
    }
    return;
  }

  // ウィンドウから離れたら自動で一時停止
  if (scene == PLAY && !focused) {
    setPause(true);
    return;
  }

  if (stampRequest) {
    stampRequest = false;
    doStamp();
  }

  drawBackground();

  if (scene == TITLE) drawTitle();
  else if (scene == PLAY) playGame();
  else drawResult();

  drawEffects();
  drawHanko(); // カーソルは最前面
}

void setPause(boolean p) {
  paused = p;
  if (p) {
    cursor(ARROW);
    noStroke();
    fill(0, 170);
    rect(0, 0, width, height);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(56);
    text("一時停止", width / 2, 250);
    textSize(22);
    text("Pキーで再開", width / 2, 320);
  } else {
    noCursor();
  }
}

void keyPressed() {
  if ((key == 'p' || key == 'P') && scene == PLAY) setPause(!paused);
  if (key == ' ') stampRequest = true; // Arduinoなしで試す用
}

void drawBackground() {
  background(fever() ? color(70, 20, 90) : color(25, 20, 45));
  // 集中線は文字の邪魔にならないようゆっくり＆薄めに
  float v = (scene == PLAY) ? map(frames, 0, TIME_LIMIT, 6, 14) : 3;
  if (fever()) v *= 1.6;
  for (int i = 0; i < lines.length; i++) {
    float[] l = lines[i];
    l[1] -= v * (0.5 + l[2] / 120);
    if (l[1] < -l[2]) {
      l[0] = random(width);
      l[1] = height + random(100);
    }
    stroke(fever() ? rainbow(i * 25 + frameCount * 6) : color(120, 190, 255), 70);
    strokeWeight(2);
    line(l[0], l[1], l[0], l[1] + l[2]);
  }
  noStroke();
}

void drawEffects() {
  for (int i = sparks.size() - 1; i >= 0; i--) {
    Spark p = sparks.get(i);
    p.display();
    if (p.t <= 0) sparks.remove(i);
  }
  for (int i = rings.size() - 1; i >= 0; i--) {
    Ring r = rings.get(i);
    r.display();
    if (r.t <= 0) rings.remove(i);
  }
  for (int i = pops.size() - 1; i >= 0; i--) {
    Pop p = pops.get(i);
    p.display();
    if (p.t <= 0) pops.remove(i);
  }
  if (flash > 0) {
    fill(flashColor, flash);
    rect(0, 0, width, height);
    flash -= 8;
  }
}

void burst(float x, float y, int n) {
  for (int i = 0; i < n; i++) sparks.add(new Spark(x, y));
}

void startGame() {
  msgs.clear();
  score = 0;
  life = 3;
  combo = 0;
  frames = 0;
  stampCount = 0;
  passCount = 0;
  spawned = 0;
  lastWasTrap = false;
  noticeTime = 0;
  sparks.clear();
  pops.clear();
  rings.clear();
  lastMiss = "";
  scene = PLAY;
}

void playGame() {
  frames++;
  float t = frames / (float) TIME_LIMIT;
  float speed = lerp(1.0, 1.9, t);      // 旧: 1.8〜3.6（読める速さに）
  if (fever()) speed *= 1.1;
  float gap = lerp(120, 95, t);         // 吹き出しの間隔
  if (frames == TIME_LIMIT - 600) pops.add(new Pop("ラストスパート！", 400, 300, 56, color(255, 230, 0)));

  // 前の吹き出しと間隔が空いたら次を出す
  if (msgs.isEmpty() || msgs.get(msgs.size() - 1).y < height - gap) {
    msgs.add(new Msg());
  }

  pushMatrix();
  translate(random(-shake, shake), random(-shake, shake));
  shake *= 0.85;

  for (int i = msgs.size() - 1; i >= 0; i--) {
    Msg m = msgs.get(i);
    m.y -= speed;
    if (m.stamped) {
      m.stampT++;
      // 押印の結果をしばらく見せてから、押した吹き出しは吹っ飛ぶ
      if (!m.bad && m.stampT > STAMP_HOLD) {
        m.vx = m.vx * 1.15 + m.dir * 0.6;
        m.x += m.vx;
      }
    }

    // 送信ラインに到達したら判定
    if (!m.judged && m.y <= LINE_Y) {
      m.judged = true;
      if (m.trap) {
        passCount++;
        score += 300;
        pops.add(new Pop("見切り！ +300", m.x + m.w / 2, LINE_Y + 80, 34, color(100, 255, 200)));
        note(0, 79, 100);
        note(0, 86, 100);
        showNotice("ナイス判断！ そこは「。」が正解", true);
      } else {
        pops.add(new Pop("マルハラ！", m.x + m.w / 2, LINE_Y + 80, 40, color(255, 70, 90)));
        miss("マルハラ発生… 「" + m.body + "。」");
      }
    }
    m.display();
    if (m.y < -80 || m.x < -m.w || m.x > width) msgs.remove(i);
  }

  popMatrix();
  drawHeader();

  if (noticeTime > 0) {
    noticeTime--;
    fill(noticeGood ? color(40, 140, 90) : color(200, 40, 50));
    rect(100, 98, 600, 40, 20);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(18);
    text(notice, 400, 116);
  }

  if (life <= 0 || frames >= TIME_LIMIT) {
    scene = RESULT;
    resultFrames = 0;
    newRecord = score > hiScore;
    if (newRecord) hiScore = score;
  }
}

void miss(String s) {
  life--;
  combo = 0;
  lastMiss = s;
  shake = 14;
  flash = 70;
  flashColor = color(255, 0, 40);
  note(1, 36, 127);
  note(1, 37, 127);
  showNotice(s, false);
}

void showNotice(String s, boolean good) {
  notice = s;
  noticeGood = good;
  noticeTime = 120;
}

// ボタンが押された（シリアルで「1」を受信した）ときの押印処理。位置はmouseX/mouseY
void doStamp() {
  pressAnim = 10;

  if (scene == TITLE) {
    startGame();
  } else if (scene == RESULT) {
    if (resultFrames > 60) startGame(); // 連打で飛ばさないように
  } else {
    // 判定範囲内でいちばん近い「。」を選ぶ
    Msg target = null;
    float best = HIT_R;
    for (Msg m : msgs) {
      if (m.judged || m.y <= LINE_Y) continue;
      float d = dist(mouseX, mouseY, m.maruX(), m.maruY());
      if (d < best) {
        best = d;
        target = m;
      }
    }

    if (target == null) { // 空振り（ペナルティなし）
      rings.add(new Ring(mouseX, mouseY, color(190), 34));
      return;
    }

    target.judged = true;
    target.stamped = true;
    target.dir = (target.x + target.w / 2 < width / 2) ? -1 : 1;
    rings.add(new Ring(target.maruX(), target.maruY(), color(240, 50, 50), 70));

    if (target.trap) {
      target.bad = true;
      miss("その文に「！」はダメ！");
    } else {
      combo++;
      stampCount++;
      int gain = (100 + min(combo - 1, 20) * 30) * (combo >= FEVER ? 2 : 1);
      score += gain;
      hit(target, gain);
    }
  }
}

void hit(Msg m, int gain) {
  float x = m.maruX(), y = m.maruY();
  burst(x, y, 15 + min(combo, 20) * 2);
  shake = min(2 + combo / 3.0, 8);
  comboScale = 1.8;
  flash = 18;
  flashColor = color(255);
  String[] words = { "ナイス！", "いいね！", "最高！", "神！" };
  pops.add(new Pop(words[min(combo / 4, 3)] + " +" + gain, x, y - 50, 30 + min(combo, 20), color(255, 230, 0)));

  // コンボで音程が上がる
  int step = min(combo - 1, 14);
  note(0, 72 + (step / 5) * 12 + SCALE[step % 5], 120);
  note(9, 39, 90);

  // 15コンボごとにライフ回復
  if (combo % 15 == 0 && life < 3) {
    life++;
    pops.add(new Pop("ライフ回復！ ♥", 400, 200, 40, color(255, 130, 150)));
    note(0, 96, 110);
  }

  if (combo == FEVER) {
    pops.add(new Pop("FEVER！！ 得点2倍", 400, 280, 60, color(255, 80, 200)));
    note(9, 49, 120);
    burst(400, 280, 100);
  }
}

// ---------- 画面 ----------

void drawHeader() {
  noStroke();
  fill(60, 45, 50);
  rect(0, 0, width, LINE_Y);
  fill(230, 60, 60);
  rect(0, LINE_Y - 5, width, 5);

  fill(255);
  textSize(24);
  textAlign(LEFT, CENTER);
  text("SCORE " + score, 20, 30);
  comboScale = lerp(comboScale, 1, 0.2);
  fill(fever() ? rainbow(frameCount * 10) : color(255, 230, 0));
  textSize(22 * comboScale);
  text(combo + " コンボ", 20, 64);
  fill(255);

  textAlign(CENTER, CENTER);
  textSize(32);
  text("残り " + ceil((TIME_LIMIT - frames) / 60.0) + " 秒", width / 2, 40);

  textAlign(RIGHT, CENTER);
  textSize(24);
  String hearts = "";
  for (int i = 0; i < 3; i++) hearts += (i < life) ? "♥" : "♡";
  fill(255, 120, 130);
  text(hearts, width - 20, 40);

  textSize(14);
  fill(200);
  text("P: 一時停止", width - 20, 72);
}

void drawTitle() {
  textAlign(CENTER, CENTER);
  fill(220, 50, 50);
  textSize(60);
  text("マルハラ防止！ハンコ", width / 2, 130);

  fill(255);
  stroke(60, 45, 50);
  strokeWeight(3);
  rect(100, 220, 600, 220, 24);
  noStroke();

  fill(60, 45, 50);
  textSize(21);
  text("文末の赤い「。」をクリックして「！」に押し替えよう", width / 2, 262);
  text("押さずに赤い線まで届くとマルハラ発生", width / 2, 304);
  fill(200, 40, 50);
  text("ただし謝罪・お悔やみなどの文は押しちゃダメ！", width / 2, 362);
  fill(60, 45, 50);
  text("ライフ3つで60秒耐えればクリア", width / 2, 404);

  fill(255);
  textSize(26);
  if (frameCount / 30 % 2 == 0) text("クリックでスタート", width / 2, 510);
  if (hiScore > 0) {
    textSize(20);
    fill(255, 230, 0);
    text("ハイスコア " + hiScore, width / 2, 470);
  }
}

void drawResult() {
  resultFrames++;
  textAlign(CENTER, CENTER);
  fill(220, 50, 50);
  textSize(56);
  text(life > 0 ? "クリア！" : "ゲームオーバー。", width / 2, 130);

  fill(255);
  textSize(40);
  text("SCORE " + score, width / 2, 215);
  if (newRecord) {
    fill(255, 230, 0);
    textSize(24);
    text("NEW RECORD！", width / 2, 255);
  }

  String rank = "まだ文面が硬めです。";
  if (score >= 26000) rank = "称号：伝説の！職人";
  else if (score >= 14000) rank = "称号：空気が読める人！";
  else if (score >= 6000) rank = "称号：見習いハンコ係";
  fill(255);
  textSize(26);
  text(rank, width / 2, 320);

  textSize(20);
  text("押印 " + stampCount + " 回　／　見切り " + passCount + " 回　／　ハイスコア " + hiScore, width / 2, 375);

  if (life <= 0) {
    textSize(18);
    text("最後のミス：" + lastMiss, width / 2, 425);
  }
  textSize(22);
  if (resultFrames > 60) text("クリックでもう一度", width / 2, 500);
}

// ---------- ！ハンコのカーソル（印面の中心がクリック位置） ----------

void drawHanko() {
  boolean pressing = pressAnim > 0;
  float down = pressing ? 0 : 12; // 押すと沈む（差を大きく）
  if (pressing) pressAnim--;

  // 印面（下の文字が透けて見える）
  stroke(220, 40, 40);
  strokeWeight(3);
  fill(255, 60, 60, pressing ? 150 : 35);
  ellipse(mouseX, mouseY, 80, 80);
  if (pressing) {
    noStroke();
    fill(220, 40, 40, 200);
    textAlign(CENTER, CENTER);
    textSize(52);
    text("！", mouseX, mouseY - 4);
  }

  // 持ち手（右上に傾ける）
  pushMatrix();
  translate(mouseX + 26 + down, mouseY - 26 - down);
  rotate(QUARTER_PI);
  stroke(110, 65, 35);
  strokeWeight(2);
  fill(190, 130, 80);
  rect(-13, -66, 26, 62, 12);
  fill(220, 40, 40);
  rect(-16, -10, 32, 12, 3);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(32);
  text("！", 0, -40);
  popMatrix();
  noStroke();
}

// ---------- メッセージ吹き出し ----------

class Msg {
  String body;
  boolean trap, stamped, judged, bad;
  float x, y, w, vx;
  int stampT = 0, dir = 1;
  final int FS = 28, PAD = 22, H = 70;

  Msg() {
    // 最初の数個は必ず普通の文、罠は連続しない。後半ほど罠が増える
    float rate = map(frames, 0, TIME_LIMIT, 0.2, 0.35);
    trap = (spawned >= 4 && !lastWasTrap && random(1) < rate);
    lastWasTrap = trap;
    spawned++;

    String[] list = trap ? TRAP : NORMAL;
    do {
      body = list[int(random(list.length))];
    } while (body.equals(lastText));
    lastText = body;

    textSize(FS);
    w = textWidth(body) + FS + PAD * 2;
    x = random(30, width - w - 30);
    y = height;
  }

  // 「。」の位置（文字セルの中心）
  float maruX() {
    textSize(FS);
    return x + PAD + textWidth(body) + FS * 0.5;
  }

  float maruY() {
    return y + H / 2;
  }

  void display() {
    float dx = (bad && stampT < 20) ? random(-3, 3) : 0; // 押しちゃダメな文はブルッと震える

    stroke(60, 45, 50);
    strokeWeight(2);
    if (stamped) fill(bad ? color(255, 205, 205) : color(255, 246, 185));
    else fill(255);
    rect(x + dx, y, w, H, 22);
    noStroke();

    fill(50);
    textAlign(LEFT, CENTER);
    textSize(FS);
    text(body, x + PAD + dx, y + H / 2);
    float end = x + PAD + textWidth(body);
    float cx = end + FS * 0.5 + dx, cy = y + H / 2;

    if (stamped) {
      // 押印アニメ：大きく → ドンッと縮んで定着
      float s = 1 + max(0, 10 - stampT) * 0.15;
      pushMatrix();
      translate(cx, cy);
      scale(s);
      stroke(220, 40, 40);
      strokeWeight(3);
      fill(255, 255, 255, 0);
      noFill();
      ellipse(0, 0, 48, 48);
      noStroke();
      fill(220, 40, 40);
      textAlign(CENTER, CENTER);
      textSize(36);
      text("！", 0, -3);
      popMatrix();

      // 結果ラベル
      textAlign(CENTER, CENTER);
      textSize(16);
      if (bad) {
        fill(200, 30, 40);
        text("✕ NG", cx, y - 12);
      } else {
        fill(40, 140, 90);
        text("✔ 押印", cx, y - 12);
      }
    } else {
      // 「。」を赤く目立たせる（ここが狙う場所）
      fill(220, 40, 40);
      text("。", end, y + H / 2);

      // ハンコが射程に入ったら狙いのリングを表示
      if (!judged && y > LINE_Y && dist(mouseX, mouseY, cx, cy) < HIT_R) {
        noFill();
        stroke(255, 160, 0);
        strokeWeight(3);
        float r = 60 + sin(frameCount * 0.3) * 4;
        ellipse(cx, cy, r, r);
        noStroke();
      }
    }
  }
}

// ---------- 演出 ----------

class Spark {
  float x, y, vx, vy, t = 40;
  int c;
  Spark(float px, float py) {
    x = px;
    y = py;
    float a = random(TWO_PI), v = random(3, 14);
    vx = cos(a) * v;
    vy = sin(a) * v;
    c = rainbow(random(360));
  }
  void display() {
    x += vx;
    y += vy;
    vx *= 0.92;
    vy = vy * 0.92 + 0.3;
    t--;
    stroke(c, t * 7);
    strokeWeight(4);
    line(x, y, x - vx * 2, y - vy * 2);
    noStroke();
  }
}

// 広がる輪（押印の衝撃波）
class Ring {
  float x, y, r = 10, maxR, t = 18;
  int c;
  Ring(float x, float y, int c, float maxR) {
    this.x = x;
    this.y = y;
    this.c = c;
    this.maxR = maxR;
  }
  void display() {
    t--;
    r += (maxR - r) * 0.25;
    noFill();
    stroke(c, t * 14);
    strokeWeight(4);
    ellipse(x, y, r * 2, r * 2);
    noStroke();
  }
}

class Pop {
  String s;
  float x, y, size, t = 45;
  int c;
  Pop(String s, float x, float y, float size, int c) {
    this.s = s;
    this.x = constrain(x, 180, 620);
    this.y = y;
    this.size = size;
    this.c = c;
  }
  void display() {
    t--;
    y -= 1.2;
    textAlign(CENTER, CENTER);
    textSize(size * (1 + max(0, t - 37) * 0.1)); // 出た瞬間に大きく
    fill(0, t * 12);
    text(s, x + 3, y + 3);
    fill(c, t * 12);
    text(s, x, y);
  }
}
