// SELECT画面で使う画像とアイテム
ArrayList<FloatingItem> items = new ArrayList<FloatingItem>();
boolean isSelectInit = false;
int explain;

// 背景に流れるアイテムの設定
float stepX = 300;
float stepY = 300;
float moveSpeedX = 0.4;
float moveSpeedY = -0.6;
float itemAngle = 15;
float itemScale = 1.8;
float totalW, totalH;

// ステージカードの設定
int STAGE_COUNT = 3;
float STAGE_CARD_WIDTH = 250;
float STAGE_CARD_GAP = 375;
float STAGE_IMAGE_HEIGHT = 380;
float STAGE_IMAGE_Y = 490;
float STAGE_CARD_TOP = 200;
float STAGE_CARD_HEIGHT = 500;
float STAGE_CARD_CORNER = 100;
float STAGE_START_Y = 840;
String STAGE_TITLE[] ={"上司","彼女","母親"};
String STAGE_START_LABEL = "START";

// この画面に表示する追加ボタンの設定
float SELECT_BUTTON_X = 150;
float SELECT_BUTTON_Y = 150;
float SELECT_BUTTON_WIDTH = 240;
float SELECT_BUTTON_HEIGHT = 240;
String SELECT_BUTTON_NEXT_PAGE = "TITLE";
String SELECT_BUTTON_LABEL = "もどる"; // 文字を表示する場合は、例: "戻る"
float SELECT_BUTTON_LABEL_SIZE = 32;
int SELECT_BUTTON_COLOR = STAMP_COLOR;
int SELECT_BUTTON_HOVER_COLOR = STAMP_HOVER_COLOR;
int SELECT_BUTTON_TEXT_COLOR = color(0);

boolean isSelectButtonAtMouse() {
  for (int i = 0; i < STAGE_COUNT; i++) {
    float buttonX = width / 2 + (i - 1) * STAGE_CARD_GAP;
    if (dist(mouseX, mouseY, buttonX, STAGE_START_Y) <= HIT_RADIUS) {
      return true;
    }
  }

  return dist(mouseX, mouseY, SELECT_BUTTON_X, SELECT_BUTTON_Y) <= HIT_RADIUS;
}

void SELECT() {
  drawSelectBackground();

  // 画面タイトル
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(80);
  text("ステージセレクト", width / 2, 100);

  // ステージカードを横に並べる
  for (int i = 0; i < STAGE_COUNT; i++) {
    float x = width / 2 - STAGE_CARD_WIDTH / 2
      + (i - 1) * STAGE_CARD_GAP;

    // カード本体
    fill(STAGE_SELECT_CARD_FILL_COLORS[i]);
    stroke(STAGE_SELECT_ACCENT_COLORS[i]);
    strokeWeight(2);
    rect(x, STAGE_CARD_TOP, STAGE_CARD_WIDTH,
         STAGE_CARD_HEIGHT, STAGE_CARD_CORNER);

    fill(STAGE_SELECT_ACCENT_COLORS[i]);
    textSize(40);
    text(STAGE_TITLE[i], x + STAGE_CARD_WIDTH / 2, 250);

    // 画像の縦横比を保ちながら、高さをそろえる
    imageMode(CENTER);
    PImage stageImage = images[IMG_CHARA_1 + i];
    float imageHeight = STAGE_IMAGE_HEIGHT;
    float imageWidth = stageImage != null && stageImage.height > 0
      ? stageImage.width * (imageHeight / stageImage.height)
      : 0;
    if (stageImage != null) {
      image(stageImage, x + STAGE_CARD_WIDTH / 2,
            STAGE_IMAGE_Y, imageWidth, imageHeight);
    }
    imageMode(CORNER);

    // ステージ開始ボタン（最初の画面と同じホバー・押下演出）
    drawButton(
      x + STAGE_CARD_WIDTH / 2, STAGE_START_Y,
      STAGE_CARD_WIDTH, STAGE_CARD_WIDTH,
      "EXPLAIN", STAGE_START_LABEL, 35,
      STAGE_SELECT_ACCENT_COLORS[i],
      STAGE_SELECT_HOVER_COLORS[i], color(0), i
    );
  }

  // 戻るボタン
  drawButton(
    SELECT_BUTTON_X, SELECT_BUTTON_Y,
    SELECT_BUTTON_WIDTH, SELECT_BUTTON_HEIGHT,
    SELECT_BUTTON_NEXT_PAGE, SELECT_BUTTON_LABEL,
    SELECT_BUTTON_LABEL_SIZE, SELECT_BUTTON_COLOR,
    SELECT_BUTTON_HOVER_COLOR, SELECT_BUTTON_TEXT_COLOR
  );

  // クリックエフェクトを一番手前に表示
  drawClickEffects();
}

void drawSelectBackground() {
  if (!isSelectInit) {
    int cols = ceil(width / stepX) + 2;
    int rows = ceil(height / stepY) + 2;
    totalW = cols * stepX;
    totalH = rows * stepY;

    // 画面の外側までアイテムを並べ、端で繰り返す
    int count = 0;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        float offsetX = (r % 2 == 1) ? stepX * 0.5 : 0;
        float x = c * stepX + offsetX - stepX;
        float y = r * stepY - stepY;

        // 一定間隔でキャラクター画像を混ぜる
        boolean isChara = count % 23 == 3;
        items.add(new FloatingItem(x, y, isChara));
        count++;
      }
    }
    isSelectInit = true;
  }

  // 背景と流れるアイテム
  background(225, 245, 248);
  for (FloatingItem item : items) {
    item.update();
    item.display();
  }
}

class FloatingItem {
  float x, y;
  boolean isCharacter;
  PImage myChara; // ★このアイテム専用のランダム画像

  FloatingItem(float x, float y, boolean isCharacter) {
    this.x = x;
    this.y = y;
    this.isCharacter = isCharacter;

    // キャラクター枠なら、chara1〜3の中からランダムに1枚割り当てる
    if (isCharacter) {
      int randIdx = int(random(STAGE_COUNT));
      this.myChara = images[IMG_CHARA_1 + randIdx];
    }
  }

  void update() {
    x += moveSpeedX;
    y += moveSpeedY;

    if (x > width + stepX) {
      x -= totalW;
    } else if (x < -stepX) {
      x += totalW;
    }

    if (y < -stepY) {
      y += totalH;
    } else if (y > height + stepY) {
      y -= totalH;
    }
  }

  void display() {
    pushStyle();
    pushMatrix();
    translate(x, y);
    rotate(radians(itemAngle));
    scale(itemScale);

    if (isCharacter) {
      if (myChara != null) {
        // ★ランダムに選ばれた画像を表示
        tint(255, 170); // 半透明にして背景に馴染ませる（濃くしたい場合は255）
        imageMode(CENTER);
        // 元の画像の縦横比を保ったまま高さを100にする計算
        float autoW = myChara.width * (100.0 / myChara.height);
        image(myChara, 0, 0, autoW, 100);
        noTint();
      } else {
        // 画像が見つからない時の仮キャラクター
        noStroke();
        fill(120, 130, 140, 130);
        ellipse(0, -28, 22, 22);
        rectMode(CENTER);
        rect(0, 5, 24, 40, 5);
        rect(-6, 35, 9, 25);
        rect(6, 35, 9, 25);
      }
    } else {
      // 「！」マーク
      noStroke();
      fill(175, 200, 205, 150);
      quad(-7, -35, 7, -35, 5, 8, -5, 8);
      ellipse(0, 24, 13, 13);
    }
    popMatrix();
    popStyle();
  }
}
