// ▼ 衝撃波の輪＆「！」の設定
int FX_RING_COLOR = color(255, 0, 0);
float FX_RING_MAX_R = 130;
float FX_RING_WEIGHT = 5.0;
int FX_RING_LIFE = 40;
String FX_RING_TEXT = "！";
float FX_TEXT_SCALE = 1.35;

// ▼ 虹色の火花の設定
int FX_SPARK_COUNT = 45;
int FX_SPARK_LIFE = 60;
float FX_SPARK_MIN_V = 10.0;
float FX_SPARK_MAX_V = 30.0;
float FX_SPARK_MIN_W = 4.0;
float FX_SPARK_MAX_W = 9.0;
float FX_SPARK_GRAVITY = 0;
float FX_SPARK_TAIL = 2.5;

ArrayList<Spark> sparks = new ArrayList<Spark>();
ArrayList<Ring> rings = new ArrayList<Ring>();

// マウスクリック時の処理（gameState管理に統一済み）
void mousePressed() {
  if (gameState.equals("LOAD")) return;

  if (gameState.equals("TITLE")) {
    float d = dist(mouseX, mouseY, STAMP_X, STAMP_Y);
    boolean isCenterArea = (d <= HIT_RADIUS);

    if (isCenterArea && !stampSuccess) {
      stampSuccess = true;
      stateTimer = millis();
    }
    spawnClickEffect(mouseX, mouseY, isCenterArea);
  }
  else if (gameState.equals("SELECT")) {
    spawnClickEffect(mouseX, mouseY, isSelectButtonAtMouse());
  }
  else if (gameState.equals("EXPLAIN")) {
    spawnClickEffect(mouseX, mouseY, isExplainButtonAtMouse());
  }
  else if (gameState.equals("GAME1")
        || gameState.equals("GAME2")
        || gameState.equals("GAME3")) {
    game1MousePressed();
  }
}

void spawnClickEffect(float x, float y, boolean keep) {
  rings.add(new Ring(x, y, keep));
  for (int i = 0; i < FX_SPARK_COUNT; i++) {
    sparks.add(new Spark(x, y));
  }
}

void drawClickEffects() {
  pushStyle();
  noFill();
  stroke(255, 0, 0, 50);
  strokeWeight(2);
  if (!gameState.equals("GAME1")
      && !gameState.equals("GAME2")
      && !gameState.equals("GAME3")) {
    ellipse(mouseX, mouseY, 260, 260);
  }

  for (int i = sparks.size() - 1; i >= 0; i--) {
    Spark p = sparks.get(i);
    p.display();
    if (p.t <= 0) sparks.remove(i);
  }
  for (int i = rings.size() - 1; i >= 0; i--) {
    Ring r = rings.get(i);
    r.display();
    if (!r.keep && r.t <= 0) {
      rings.remove(i);
    }
  }
  popStyle();
}

int rainbow(float h) {
  colorMode(HSB, 360, 100, 100);
  int c = color(h % 360, 80, 100);
  colorMode(RGB, 255);
  return c;
}

class Spark {
  float x, y, vx, vy;
  float t, maxT;
  float weight;
  int c;
  Spark(float px, float py) {
    x = px;
    y = py;
    maxT = FX_SPARK_LIFE;
    t = maxT;
    float a = random(TWO_PI);
    float v = random(FX_SPARK_MIN_V, FX_SPARK_MAX_V);
    vx = cos(a) * v;
    vy = sin(a) * v;
    weight = random(FX_SPARK_MIN_W, FX_SPARK_MAX_W);
    c = rainbow(random(360));
  }
  void display() {
    x += vx;
    y += vy;
    vx *= 0.91;
    vy = vy * 0.91 + FX_SPARK_GRAVITY;
    t--;
    float alpha = map(t, 0, maxT, 0, 255);
    stroke(c, alpha);
    strokeWeight(weight);
    line(x, y, x - vx * FX_SPARK_TAIL, y - vy * FX_SPARK_TAIL);
  }
}

class Ring {
  float x, y, r = 10;
  float t, maxT;
  boolean keep;

  Ring(float x, float y, boolean keep) {
    this.x = x;
    this.y = y;
    this.maxT = FX_RING_LIFE;
    this.t = maxT;
    this.keep = keep;
  }

  void display() {
    r += (FX_RING_MAX_R - r) * 0.25;
    float alpha;

    if (keep) {
      alpha = 255;
    } else {
      t--;
      alpha = map(t, 0, maxT, 0, 255);
    }

    noFill();
    stroke(FX_RING_COLOR, alpha);
    strokeWeight(FX_RING_WEIGHT);
    ellipse(x, y, r * 2, r * 2);

    drawCuteExclamation(x, y, r, alpha);
  }
}

void drawCuteExclamation(float x, float y, float r, float alpha) {
  pushStyle();
  pushMatrix();
  translate(x, y);

  noStroke();
  fill(FX_RING_COLOR, alpha);

  float barTopY = -r * 0.56;
  float barBottomY = r * 0.16;
  float topW = r * 0.28;
  float bottomW = r * 0.16;

  stroke(FX_RING_COLOR, alpha);
  strokeWeight(r * 0.08);
  strokeJoin(ROUND);

  quad(
    -topW / 2, barTopY,
     topW / 2, barTopY,
     bottomW / 2, barBottomY,
    -bottomW / 2, barBottomY
  );

  noStroke();
  float dotY = r * 0.44;
  float dotSize = r * 0.24;
  ellipse(0, dotY, dotSize, dotSize);

  popMatrix();
  popStyle();
}
