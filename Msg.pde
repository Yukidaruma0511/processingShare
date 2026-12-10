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