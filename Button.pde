ArrayList<AutoButton> autoButtons = new ArrayList<AutoButton>();
boolean wasMousePressed = false;

// 基本形：サイズと見た目は下の既定値を使う
void drawButton(float x, float y, String nextPage) {
  drawButton(
    x, y, 240, 240, nextPage,
    "", 32,
    STAMP_COLOR,
    STAMP_HOVER_COLOR,
    color(255),
    -1
  );
}

// 詳細形：サイズ、文字、色を呼び出し元から指定する
void drawButton(
  float x, float y, float w, float h,
  String nextPage, String label, float labelSize,
  int outlineColor, int hoverColor, int labelColor
) {
  drawButton(x, y, w, h, nextPage, label, labelSize,
             outlineColor, hoverColor, labelColor, -1);
}

// ステージ番号など、遷移先へ渡す番号も指定する形
void drawButton(
  float x, float y, float w, float h,
  String nextPage, String label, float labelSize,
  int outlineColor, int hoverColor, int labelColor,
  int nextExplainIndex
) {
  AutoButton button = findButton(x, y, nextPage);

  if (button == null) {
    button = new AutoButton(x, y, w, h, nextPage);
    autoButtons.add(button);
  }

  button.setAppearance(w, h, label, labelSize,
                       outlineColor, hoverColor, labelColor,
                       nextExplainIndex);

  // 押した瞬間だけ処理する
  if (mousePressed && !wasMousePressed) {
    button.handleMousePressed();
  }

  button.display();

  // 次のクリックを受け付けられるよう、離した状態を記録する
  if (!mousePressed) {
    wasMousePressed = false;
  }
}

AutoButton findButton(float x, float y, String nextPage) {
  for (AutoButton button : autoButtons) {
    if (button.x == x && button.y == y && button.nextPage.equals(nextPage)) {
      return button;
    }
  }
  return null;
}

class AutoButton {
  // 位置とサイズ
  float x, y, w, h;
  float currentW, currentH;

  // ボタンを押した後の遷移先
  String nextPage;

  // 見た目
  String label = "";
  float labelSize = 32;
  int outlineColor = STAMP_COLOR;
  int hoverColor = STAMP_HOVER_COLOR;
  int labelColor = color(0);
  int nextExplainIndex = -1;

  // 押下状態
  boolean pressed = false;
  int pressedAt = 0;

  AutoButton(float x, float y, float w, float h, String nextPage) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.currentW = w;
    this.currentH = h;
    this.nextPage = nextPage;
  }

  void setAppearance(float w, float h, String label, float labelSize,
                     int outlineColor, int hoverColor, int labelColor,
                     int nextExplainIndex) {
    this.w = w;
    this.h = h;
    this.label = label;
    this.labelSize = labelSize;
    this.outlineColor = outlineColor;
    this.hoverColor = hoverColor;
    this.labelColor = labelColor;
    this.nextExplainIndex = nextExplainIndex;
  }

  void display() {
    boolean isHover = isHovered();
    float targetScale = isHover ? 1.15 : 1.0;
    currentW = lerp(currentW, w * targetScale, 0.15);
    currentH = lerp(currentH, h * targetScale, 0.15);
    pushStyle();

    if (pressed) {
      drawDottedCircle(isHover);
      drawCuteExclamation(x, y, min(w, h) * 0.28, 255);
      drawLoadingSpinner(SPINNER_X, SPINNER_Y);

      if (millis() - pressedAt >= WAIT_TIME_MS) {
        // 押した画面のクリック跡を、遷移先へ持ち越さない
        rings.clear();
        sparks.clear();
        if (nextPage.equals("GAME1")
            || nextPage.equals("GAME2")
            || nextPage.equals("GAME3")) {
          // ゲーム画面に入るたびに新しいプレイとして初期化する
          game1Started = false;
        }
        gameState = nextPage;
        if (nextExplainIndex >= 0) {
          explain = nextExplainIndex;
        }
        pressed = false;
      }
    } else {
      drawDottedCircle(isHover);
    }

    drawLabel();
    popStyle();
  }

  void drawDottedCircle(boolean isHover) {
    noFill();
    stroke(isHover ? hoverColor : outlineColor);
    strokeWeight(STAMP_WEIGHT);
    strokeCap(SQUARE);

    float angleStep = TWO_PI / STAMP_DASH_COUNT;
    for (int i = 0; i < STAMP_DASH_COUNT; i++) {
      float startAngle = angleStep * i;
      float endAngle = startAngle + angleStep * STAMP_DASH_RATIO;
      arc(x, y, currentW, currentH, startAngle, endAngle);
    }
  }

  void drawLabel() {
    if (label.length() == 0) {
      return;
    }

    fill(labelColor);
    textAlign(CENTER, CENTER);
    textSize(labelSize);
    text(label, x, y);
  }

  void handleMousePressed() {
    if (!pressed && isWithinClickRadius()) {
      wasMousePressed = true;
      if (nextPage.equals("VERSUS")) {
        explain = nextExplainIndex;
        rings.clear();
        sparks.clear();
        startVersus(millis());
        return;
      }
      pressed = true;
      pressedAt = millis();
    }
  }

  boolean isHovered() {
    return dist(mouseX, mouseY, x, y) <= min(w, h) / 2;
  }

  boolean isWithinClickRadius() {
    return dist(mouseX, mouseY, x, y) <= HIT_RADIUS;
  }
}
