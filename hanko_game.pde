// マルハラ防止ゲーム「！ハンコ」 改良版 (Processing / Javaモード)
// 操作: ハンコ型コントローラーのボタン（シリアルで「1」を受信）で押印 / マウスX・Yで位置
// デバッグ用: スペースキーでも押印できる / Pキーで一時停止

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
final int FEVER = 8;            // このコンボ数でフィーバー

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

void setup() {
  size(800, 600);
  frameRate(60);
  textFont(createFont("SansSerif", 48, true));
  noCursor();

  initEffects();
  initSound();
  initSerial();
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

boolean fever() {
  return scene == PLAY && combo >= FEVER;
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
  clearEffects();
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