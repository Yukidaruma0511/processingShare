// ステージごとの見た目をまとめて調整する設定

// SELECTのステージカード：上司 / 彼女 / 母親
int[] STAGE_SELECT_CARD_FILL_COLORS = {
  color(255, 240, 220, 185),
  color(255, 232, 241, 185),
  color(232, 240, 255, 185)
};
int[] STAGE_SELECT_ACCENT_COLORS = {
  color(190, 105, 45),
  color(205, 80, 125),
  color(75, 110, 175)
};
int[] STAGE_SELECT_HOVER_COLORS = {
  color(240, 145, 65),
  color(235, 115, 155),
  color(105, 150, 220)
};

// クリア / ゲームオーバーのパネルと見出し
int[] STAGE_RESULT_BACKGROUND_COLORS = {
  color(248, 242, 230),
  color(249, 235, 241),
  color(235, 241, 251)
};
String[] STAGE_RESULT_CLEAR_TITLES = {
  "理想の上司",
  "おしどりカップル",
  "仲良し親子"
};
String[] STAGE_RESULT_CLEAR_SUBTITLES = {
  "マルハラ回避",
  "マルハラ回避",
  "マルハラ回避"
};
String[] STAGE_RESULT_GAMEOVER_TITLES = {
  "辞めないでくれ",
  "気まずい空間",
  "お母さんごめんね"
};
String[] STAGE_RESULT_GAMEOVER_SUBTITLES = {
  "明日人事部と話そう",
  "喧嘩するほど仲が良い？",
  "最悪の母"
};
int[] STAGE_RESULT_PANEL_COLORS = {
  color(255, 249, 238, 242),
  color(255, 243, 248, 242),
  color(241, 246, 255, 242)
};
int[] STAGE_RESULT_CLEAR_TITLE_COLORS = {
  color(55, 145, 85),
  color(195, 75, 125),
  color(65, 110, 175)
};
int[] STAGE_RESULT_GAMEOVER_TITLE_COLORS = {
  color(190, 65, 45),
  color(190, 65, 100),
  color(85, 75, 155)
};

// ステージ別の結果画像。Assets.pde の画像番号に差し替え可能。
int[] STAGE_CLEAR_IMAGE_INDEX = {IMG_CLEAR_1, IMG_CLEAR_3, IMG_CLEAR_2};
int[] STAGE_GAMEOVER_IMAGE_INDEX = {
  IMG_GAMEOVER_1, IMG_GAMEOVER_3, IMG_GAMEOVER_2
};

// EXPLAIN画面：ステージごとの文章・背景・画像
String[] EXPLAIN_STAGE_HEADINGS = {
  "上司からのメッセージ",
  "彼女からのメッセージ",
  "母親からのメッセージ"
};
String[] EXPLAIN_STAGE_DESCRIPTIONS = {
  "仕事の返信を見極めよう！",
  "彼女への返信を見極めよう！",
  "母親への返信を見極めよう！"
};
String[] EXPLAIN_STAGE_RULES = {
  "相手を傷つける句点にハンコ！",
  "冷たく見える句点にハンコ！",
  "そっけなく見える句点にハンコ！"
};
int[] EXPLAIN_BACKGROUND_COLORS = {
  color(242, 237, 228),
  color(250, 235, 242),
  color(232, 239, 250)
};
int[] EXPLAIN_PANEL_COLORS = {
  color(255, 252, 245),
  color(255, 247, 250),
  color(246, 249, 255)
};
int[] EXPLAIN_ACCENT_COLORS = {
  color(190, 105, 45),
  color(205, 80, 125),
  color(75, 110, 175)
};
int[] EXPLAIN_LINE_COLORS = {
  color(185, 200, 215),
  color(225, 185, 200),
  color(180, 195, 225)
};
int[] EXPLAIN_MARGIN_LINE_COLORS = {
  color(230, 165, 165),
  color(225, 150, 180),
  color(155, 175, 220)
};
int[] EXPLAIN_CHARACTER_IMAGE_INDEX = {
  IMG_HEADER_BOSS, IMG_HEADER_GIRLFRIEND, IMG_HEADER_MOTHER
};

// ゲームヘッダーの左 / 右に表示する顔画像
int[] STAGE_HEADER_LEFT_IMAGE_INDEX = {
  IMG_HEADER_PROTAGONIST,
  IMG_HEADER_GIRLFRIEND,
  IMG_HEADER_MOTHER
};
int[] STAGE_HEADER_RIGHT_IMAGE_INDEX = {
  IMG_HEADER_BOSS,
  IMG_HEADER_PROTAGONIST,
  IMG_HEADER_PROTAGONIST
};
