// 画像はここに一覧をまとめ、setup()から一度だけ読み込む
final int IMG_LOGO = 0;
final int IMG_CHARA_1 = 1;
final int IMG_CHARA_2 = 2;
final int IMG_CHARA_3 = 3;
final int IMG_JOSHI = 4;
final int IMG_CLEAR_1 = 5;
final int IMG_CLEAR_2 = 6;
final int IMG_CLEAR_3 = 7;
final int IMG_GAMEOVER_1 = 8;
final int IMG_GAMEOVER_2 = 9;
final int IMG_GAMEOVER_3 = 10;
final int IMG_HEADER_PROTAGONIST = 11;
final int IMG_HEADER_BOSS = 12;
final int IMG_HEADER_GIRLFRIEND = 13;
final int IMG_HEADER_MOTHER = 14;
final int IMG_EXPLAIN = 15;
final int IMG_VERSUS_PROTAGONIST = 16;
final int IMG_VERSUS_GIRLFRIEND = 17;
final int IMG_VERSUS_MOTHER = 18;

String[] IMAGE_FILES = {
  "logo.png",
  "chara1.png",
  "chara2.png",
  "chara3.png",
  "Joshi.png",
  "CLEAR1.png",
  "CLEAR2.png",
  "CLEAR3.png",
  "GAMEOVER1.png",
  "GAMEOVER2.png",
  "GAMEOVER3.png",
  "face1.png",
  "face2.png",
  "face3.png",
  "face4.png",
  "explain.png",
  "Shujinkou.png",
  "Girlfriend.png",
  "Mother.png"
};

PImage[] images = new PImage[IMAGE_FILES.length];

void loadAllImages() {
  for (int i = 0; i < IMAGE_FILES.length; i++) {
    images[i] = loadImage(IMAGE_FILES[i]);
    if (images[i] == null) {
      println("画像を読み込めませんでした: " + IMAGE_FILES[i]);
    }
  }
}
