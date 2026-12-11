float EXPLAIN_BUTTON_X = 1200;
float EXPLAIN_BUTTON_Y = 750;

boolean isExplainButtonAtMouse() {
  return dist(mouseX, mouseY, EXPLAIN_BUTTON_X, EXPLAIN_BUTTON_Y) <= HIT_RADIUS;
}

void EXPLAIN() {
  int stage = constrain(explain, 0, STAGE_COUNT - 1);

  // ノート風の背景を描画
  drawNotebookBackground(stage);

  // 既存のカードやボタンの描画
  noStroke();
  fill(EXPLAIN_PANEL_COLORS[stage]);
  rect(150, 250, 400, 500);
  rect(650, 100, 700, 800);
  int characterImageIndex = EXPLAIN_CHARACTER_IMAGE_INDEX[stage];
  if (characterImageIndex >= 0 && characterImageIndex < images.length
      && images[characterImageIndex] != null) {
    imageMode(CENTER);
    image(images[characterImageIndex], 350, height / 2, 300, 300);
    imageMode(CORNER);
  }

  fill(EXPLAIN_ACCENT_COLORS[stage]);
  textAlign(CENTER, CENTER);
  textSize(50);
  text(STAGE_TITLE[stage] + "ステージ", 300, 110);
  image(images[15],800,350);
  fill(0);
  textSize(48);
  text(EXPLAIN_STAGE_HEADINGS[stage],1000,200);
  textSize(43);
  text(EXPLAIN_STAGE_DESCRIPTIONS[stage],1000,300);
  fill(EXPLAIN_ACCENT_COLORS[stage]);
  textSize(34);
  text(EXPLAIN_STAGE_RULES[stage],1000,600);
  drawButton(
    EXPLAIN_BUTTON_X,
    EXPLAIN_BUTTON_Y,
    240,
    240,
    "VERSUS",
    "はじめる",
    32,
    EXPLAIN_ACCENT_COLORS[stage],
    STAGE_SELECT_HOVER_COLORS[stage],
    color(0),
    stage
  );
  drawClickEffects();
}

// ノート風の背景を描く関数
void drawNotebookBackground(int stage) {
  background(EXPLAIN_BACKGROUND_COLORS[stage]);

  pushStyle(); // 他の図形の線や色に影響を与えないようにスタイルを保存

  // 横の罫線（水色〜グレー系）
  stroke(EXPLAIN_LINE_COLORS[stage]);
  strokeWeight(2);
  int lineSpacing = 45; // 行間（お好みで調整してください）
  for (int y = lineSpacing; y < height; y += lineSpacing) {
    line(0, y, width, y);
  }

  // 左側の縦線（薄い赤・ピンク系）
  stroke(EXPLAIN_MARGIN_LINE_COLORS[stage]);
  strokeWeight(3);
  line(100, 0, 100, height); // X座標100の位置に縦線

  popStyle(); // スタイルを元に戻す
}
