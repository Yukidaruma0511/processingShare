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
  text("押印 " + stampCount + " 回 ／ 見切り " + passCount + " 回 ／ ハイスコア " + hiScore, width / 2, 375);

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