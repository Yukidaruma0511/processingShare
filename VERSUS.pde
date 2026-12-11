final int VERSUS_FALL_START_MS = 720;
final int VERSUS_LAND_MS = 1280;
final int VERSUS_GROW_START_MS = 1460;
final int VERSUS_CENTER_MS = 2020;
final int VERSUS_COVER_MS = 2490;
final int VERSUS_END_MS = 3050;
int versusStartedAt;
int versusStage;
final int[] VERSUS_OPPONENT_IMAGE_INDEX = {
  IMG_JOSHI, IMG_VERSUS_GIRLFRIEND, IMG_VERSUS_MOTHER
};

void startVersus(int pressedAt) {
  versusStartedAt = pressedAt;
  versusStage = constrain(explain, 0, STAGE_COUNT - 1);
  gameState = "VERSUS";
}

void VERSUS() {
  int elapsed = millis() - versusStartedAt;
  if (elapsed >= VERSUS_END_MS) {
    game1Started = false;
    gameState = "GAME" + (versusStage + 1);
    return;
  }

  pushStyle();
  int markColor = color(235, 45, 45);
  if (elapsed >= VERSUS_COVER_MS) {
    drawGame1Background();
    float fade = (elapsed - VERSUS_COVER_MS)
      / float(VERSUS_END_MS - VERSUS_COVER_MS);
    noStroke();
    fill(markColor, 255 * (1 - fade));
    rectMode(CORNER);
    rect(0, 0, width, height);
    popStyle();
    return;
  }

  drawNotebookBackground(versusStage);
  imageMode(CENTER);
  drawVersusImage(images[IMG_LOGO], width * 0.5, height * 0.17, 460, 165);

  float slide = constrain(elapsed / 490.0, 0, 1);
  float easedSlide = 1 - pow(1 - slide, 3);
  drawVersusImage(images[VERSUS_OPPONENT_IMAGE_INDEX[versusStage]], lerp(-180, width * 0.25, easedSlide),
                  height * 0.60, 330, 415);
  drawVersusImage(images[IMG_VERSUS_PROTAGONIST], lerp(width + 180, width * 0.75, easedSlide),
                  height * 0.60, 330, 415);

  textFont(delaFont);
  textAlign(CENTER, CENTER);
  fill(45, 38, 35);
  textSize(34);
  text("VS", width * 0.5, height * 0.64);

  String message = "マルハラを防げ";
  float messageY = height * 0.87;
  textSize(62);
  textAlign(LEFT, CENTER);
  float messageX = (width - textWidth(message + "。")) * 0.5;
  float markX = messageX + textWidth(message) + textWidth("。") * 0.5;
  boolean landed = elapsed >= VERSUS_LAND_MS;
  text(landed ? message : message + "。", messageX, messageY);

  if (elapsed >= VERSUS_FALL_START_MS) {
    float fall = min(1, (elapsed - VERSUS_FALL_START_MS)
      / float(VERSUS_LAND_MS - VERSUS_FALL_START_MS));
    float dotY = messageY + 22;
    float center = constrain((elapsed - VERSUS_GROW_START_MS)
      / float(VERSUS_CENTER_MS - VERSUS_GROW_START_MS), 0, 1);
    float easedCenter = center * center * (3 - 2 * center);
    float cover = constrain((elapsed - VERSUS_CENTER_MS)
      / float(VERSUS_COVER_MS - VERSUS_CENTER_MS), 0, 1);

    float centerScale = 5;
    // 「！」全体の中心を画面中央に合わせてから、点を全画面に広げる。
    float centerDotY = height * 0.5 + 20 * centerScale;
    float coverScale = dist(width * 0.5, centerDotY, 0, 0) / 8 + 2;
    float markScale = landed
      ? lerp(lerp(1, centerScale, easedCenter), coverScale, pow(cover, 3))
      : lerp(2.8, 1, pow(fall, 4));

    pushMatrix();
    translate(lerp(markX, width * 0.5, easedCenter),
              lerp(lerp(-110, dotY, fall * fall), centerDotY, easedCenter));
    scale(markScale);
    rectMode(CENTER);
    ellipseMode(CENTER);
    noStroke();
    fill(markColor);
    rect(0, -29, 16, 39, 6);
    ellipse(0, 0, 16, 16);
    popMatrix();
  }
  popStyle();
}

void drawVersusImage(PImage asset, float x, float y, float maxW, float maxH) {
  if (asset == null) return;
  float fit = min(maxW / asset.width, maxH / asset.height);
  image(asset, x, y, asset.width * fit, asset.height * fit);
}
