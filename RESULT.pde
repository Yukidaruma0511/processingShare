void drawGame1ResultScreen(boolean cleared) {
  int stage = constrain(game1ModeIndex, 0, STAGE_COUNT - 1);

  fill(cleared
    ? STAGE_RESULT_CLEAR_TITLE_COLORS[stage]
    : STAGE_RESULT_GAMEOVER_TITLE_COLORS[stage]);

  textAlign(CORNER, CORNER);
  if (stage==0 && cleared) {
    textAlign(RIGHT);
    textSize(70);
    text("GAME CLEAR", 1400, 220);
    textSize(150);
    text("理想の上司", 1400, 370);
    textSize(70);
    text("マルハラ回避", 1400, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(1200, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_CLEAR_IMAGE_INDEX[stage], 50, 300, 620, 670);
  } else if (stage==0 && !cleared) {
    textAlign(LEFT);
    textSize(70);
    text("GAME OVER", 100, 220);
    textSize(150);
    text("辞めないでくれ", 100, 370);
    textSize(70);
    text("明日人事と話そう", 100, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(300, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_GAMEOVER_IMAGE_INDEX[stage], 800, 350, 620, 620);
  }
  
  if (stage==1 && cleared) {
    textAlign(RIGHT);
    textSize(70);
    text("GAME CLEAR", 1400, 220);
    textSize(150);
    text("仲良し親子", 1400, 370);
    textSize(70);
    text("マルハラ回避", 1400, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(1200, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_CLEAR_IMAGE_INDEX[stage], 50, 300, 620, 670);
  } else if (stage==1 && !cleared) {
    textAlign(LEFT);
    textSize(70);
    text("GAME OVER", 100, 220);
    textSize(150);
    text("あしたご飯抜きよ", 100, 370);
    textSize(70);
    text("最恐の母", 100, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(300, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_GAMEOVER_IMAGE_INDEX[stage], 800, 350, 620, 620);
  }
  
  if (stage==2 && cleared) {
    textAlign(RIGHT);
    textSize(70);
    text("GAME CLEAR", 1400, 220);
    textSize(150);
    text("おしどりカップル", 1400, 370);
    textSize(70);
    text("マルハラ回避", 1400, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(1200, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_CLEAR_IMAGE_INDEX[stage], 50, 300, 620, 670);
  } else if (stage==2 && !cleared) {
    textAlign(LEFT);
    textSize(70);
    text("GAME OVER", 100, 220);
    textSize(150);
    text("気まずい空間", 100, 370);
    textSize(70);
    text("喧嘩するほど仲がいい？", 100, 450);

    //drawButton(x, y, w, h, nextPage, label, labelSize, outlineColor, hoverColor, labelColor, -1);
    drawButton(300, 800, 300, 300, "SELECT", "おわる", 36, color(0), color(0), color(0));

    drawResultImage(STAGE_GAMEOVER_IMAGE_INDEX[stage], 800, 350, 620, 620);
  }
  
}

// 読み込みに失敗した画像は描画せず、null pointerを防ぐ。
void drawResultImage(int imageIndex, float x, float y,
                     float maxWidth, float maxHeight) {
  if (imageIndex < 0 || imageIndex >= images.length) return;
  PImage resultImage = images[imageIndex];
  if (resultImage == null || resultImage.width <= 0 || resultImage.height <= 0) {
    return;
  }

  float scale = min(maxWidth / resultImage.width,
                    maxHeight / resultImage.height);
  pushStyle();
  imageMode(CORNER);
  image(resultImage, x, y,
        resultImage.width * scale, resultImage.height * scale);
  popStyle();
}
