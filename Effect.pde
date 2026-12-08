ArrayList<Spark> sparks = new ArrayList<Spark>();
ArrayList<Pop> pops = new ArrayList<Pop>();
ArrayList<Ring> rings = new ArrayList<Ring>();
float shake = 0, flash = 0, comboScale = 1;
int flashColor;
float[][] lines = new float[60][3]; // x, y, 長さ

void initEffects() {
  for (int i = 0; i < lines.length; i++) {
    lines[i] = new float[] { random(width), random(height), random(30, 120) };
  }
}

void clearEffects() {
  sparks.clear();
  pops.clear();
  rings.clear();
}

int rainbow(float h) {
  colorMode(HSB, 360, 100, 100);
  int c = color(h % 360, 75, 100);
  colorMode(RGB, 255);
  return c;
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