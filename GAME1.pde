// GAME1：赤い送信ラインへ上がっていく返信を読み、マルハラにハンコを押す

final int GAME1_LINE_Y = 190;
final int GAME1_START_LIVES = 3;
final int GAME1_BUBBLE_HEIGHT = 100;
final int GAME1_BUBBLE_FONT_SIZE = 38;
final int GAME1_BUBBLE_PADDING = 30;
final int GAME1_STAMP_HIT_RADIUS = 70;
final int GAME1_STAMP_HOLD = 22;
final int GAME1_SPAWN_GAP = 180;
final int GAME1_FEVER_COMBO = 8;
final int GAME1_INCOMING_TYPE_MS = 1200;
final int GAME1_DURATION_MS = 60000;
final int GAME1_START_WAIT_MS = 600;
final int GAME1_END_WAIT_MS = 700;
final float GAME1_INITIAL_SPEED = 2.2;
final float GAME1_MAX_SPEED = 5.0;
final float GAME1_SPEED_RAMP = 0.6;
final int GAME1_SPEED_RAMP_FRAMES = 900;

// 会話セットごとに、相手のメッセージ1件と返信3〜5件を用意する
Game1ConversationData[] game1Conversations = {
  new Game1ConversationData("明日の会議で使う資料を作成しました。確認をお願いします。",
    new Game1ReplyData[] {
      new Game1ReplyData("資料の作成ありがとうございます！", true),
      new Game1ReplyData("内容を確認しておきます。", false),
      new Game1ReplyData("見やすくまとまっていますね！", true),
      new Game1ReplyData("修正箇所があれば連絡します。", false),
      new Game1ReplyData("早めに準備してくれて助かります！", true),
      new Game1ReplyData("丁寧に作成できていますね！", true)
    }
  ),
  new Game1ConversationData("コピー用紙の在庫が少なくなっていました。",
    new Game1ReplyData[] {
      new Game1ReplyData("報告ありがとうございます！", true),
      new Game1ReplyData("在庫数を確認しておいてください。", false),
      new Game1ReplyData("早めに気づいてくれて助かります！", true),
      new Game1ReplyData("発注が必要か確認してください。", false),
      new Game1ReplyData("細かいところまで見てくれて助かります！", true),
      new Game1ReplyData("いつも気配りができていて素晴らしいです！", true)
    }
  ),
  new Game1ConversationData("お客様から電話があり、商品の納期について問い合わせがありました。",
    new Game1ReplyData[] {
      new Game1ReplyData("電話対応ありがとうございます！", true),
      new Game1ReplyData("商品の納期を確認してください。", false),
      new Game1ReplyData("迅速に対応してくれて助かります！", true),
      new Game1ReplyData("問い合わせ内容を記録しておいてください。", false),
      new Game1ReplyData("丁寧に対応できていますね！", true),
      new Game1ReplyData("報告してくれてありがとうございます！", true)
    }
  ),
  new Game1ConversationData("取引先へのメールを送信しました。",
    new Game1ReplyData[] {
      new Game1ReplyData("送信履歴を保存してください。", false),
      new Game1ReplyData("すぐに対応してくれて助かります！", true),
      new Game1ReplyData("送信先に間違いがないか確認してください。", false),
      new Game1ReplyData("丁寧な対応で素晴らしいです！", true),
      new Game1ReplyData("安心して仕事を任せられます！", true)
    }
  ),
  new Game1ConversationData("会議室の予約が取れました。資料も人数分印刷してあります。",
    new Game1ReplyData[] {
      new Game1ReplyData("準備ありがとうございます！完璧です！", true),
      new Game1ReplyData("予約日時を共有してください。", false),
      new Game1ReplyData("先回りして準備してくれて助かります！", true),
      new Game1ReplyData("印刷した資料の部数を確認してください。", false),
      new Game1ReplyData("おかげで会議がスムーズに進められそうです！", true),
      new Game1ReplyData("細かいところまで気が利いていますね！", true)
    }
  ),
  new Game1ConversationData("発注処理が完了しました。予定していた数量で手配できています。",
    new Game1ReplyData[] {
      new Game1ReplyData("発注ありがとうございます！", true),
      new Game1ReplyData("発注内容をシステムに記録してください。", false),
      new Game1ReplyData("予定通り進めてくれて助かります！", true),
      new Game1ReplyData("納品予定日を確認してください。", false),
      new Game1ReplyData("正確に対応できていますね！", true),
      new Game1ReplyData("安心して任せられます！", true)
    }
  ),
  new Game1ConversationData("先月の売上データをまとめました。グラフも作成してあります。",
    new Game1ReplyData[] {
      new Game1ReplyData("きれいにまとめてくれてありがとうございます！", true),
      new Game1ReplyData("数値に誤りがないか再確認してください。", false),
      new Game1ReplyData("グラフまで作成してくれて助かります！", true),
      new Game1ReplyData("完成したデータを共有フォルダに保存してください。", false),
      new Game1ReplyData("とても見やすい資料ですね！", true),
      new Game1ReplyData("仕事が丁寧で素晴らしいです！", true)
    }
  ),
  new Game1ConversationData("提出した見積書に金額の誤りがありました。申し訳ありません。",
    new Game1ReplyData[] {
      new Game1ReplyData("まずは正しい金額を確認してください。", false),
      new Game1ReplyData("早めに報告してくれてありがとうございます。", false),
      new Game1ReplyData("すぐに気づけてよかったです！一緒に修正しましょう！", true),
      new Game1ReplyData("落ち着いて対応していきましょう！", true),
      new Game1ReplyData("今後は提出前の確認を徹底してください。", false),
      new Game1ReplyData("報告してくれたことは助かります！", true)
    }
  ),
  new Game1ConversationData("新しい業務システムの操作方法を覚えました。もう一人でも対応できそうです。",
    new Game1ReplyData[] {
      new Game1ReplyData("習得が早いですね！", true),
      new Game1ReplyData("操作手順をマニュアルに反映してください。", false),
      new Game1ReplyData("もう使いこなせているなんてすごいです！", true),
      new Game1ReplyData("どんどん頼もしくなっていますね！", true),
      new Game1ReplyData("努力の成果が出ていますね！", true)
    }
  ),
  new Game1ConversationData("担当していたお客様から、対応が丁寧だったとお褒めの言葉をいただきました。",
    new Game1ReplyData[] {
      new Game1ReplyData("それは素晴らしいですね！", true),
      new Game1ReplyData("お客様からの評価を記録しておいてください。", false),
      new Game1ReplyData("日頃の努力が伝わっていますね！", true),
      new Game1ReplyData("対応内容を報告書にまとめてください。", false),
      new Game1ReplyData("お客様に喜んでもらえてよかったです！", true),
      new Game1ReplyData("丁寧な仕事をしてくれてありがとう！", true)
    }
  ),
  new Game1ConversationData("今日中に終わらせる予定だった作業が、まだ半分ほど残っています。",
    new Game1ReplyData[] {
      new Game1ReplyData("進捗状況を正確に報告してください。", false),
      new Game1ReplyData("早めに状況を共有してくれて助かります！", true),
      new Game1ReplyData("残りの作業量を確認してください。", false),
      new Game1ReplyData("一緒に優先順位を整理しましょう！", true),
      new Game1ReplyData("無理せず、一つずつ進めていきましょう！", true),
      new Game1ReplyData("ここまで進められていて頑張っていますね！", true)
    }
  ),
  new Game1ConversationData("お客様からクレームの電話がありました。対応について相談したいです。",
    new Game1ReplyData[] {
      new Game1ReplyData("まずはクレームの内容を共有してください。", false),
      new Game1ReplyData("すぐに相談してくれてありがとうございます！", true),
      new Game1ReplyData("対応履歴を記録しておいてください。", false),
      new Game1ReplyData("一緒に対応方法を考えましょう！", true),
      new Game1ReplyData("一人で抱え込まずに相談してくれてよかったです！", true),
      new Game1ReplyData("落ち着いて対応できるようサポートします！", true)
    }
  ),
  new Game1ConversationData("新しい企画の案がまとまりました。自分なりに工夫してみました。",
    new Game1ReplyData[] {
      new Game1ReplyData("工夫してくれてありがとうございます！", true),
      new Game1ReplyData("企画書を提出フォルダに保存してください。", false),
      new Game1ReplyData("自分で考えて行動できていて素晴らしいです！", true),
      new Game1ReplyData("予算と実施日を記載してください。", false),
      new Game1ReplyData("面白いアイデアですね！", true),
      new Game1ReplyData("こういう積極的な姿勢はうれしいです！", true)
    }
  ),
  new Game1ConversationData("明日のプレゼン、私がメインで説明することになりました。少し不安です。",
    new Game1ReplyData[] {
      new Game1ReplyData("これまで準備してきたので大丈夫です！", true),
      new Game1ReplyData("自信を持っていきましょう！応援しています！", true),
      new Game1ReplyData("発表時間を確認しておいてください。", false),
      new Game1ReplyData("きっと上手くいきますよ！", true),
      new Game1ReplyData("困ったことがあればいつでも相談してください！", true)
    }
  ),
  new Game1ConversationData("今回のプロジェクト、無事に成功しました！先輩と一緒に仕事ができてよかったです。",
    new Game1ReplyData[] {
      new Game1ReplyData("最後までよく頑張りましたね！", true),
      new Game1ReplyData("成果を関係者に報告してください。", false),
      new Game1ReplyData("あなたの頑張りがあったからこそです！", true),
      new Game1ReplyData("今回の実績を記録に残してください。", false),
      new Game1ReplyData("一緒に仕事ができて私もうれしかったです！", true),
      new Game1ReplyData("これからも一緒に頑張っていきましょう！", true)
    }
  )
};

ArrayList<Game1Bubble> game1Bubbles = new ArrayList<Game1Bubble>();
int game1ConversationIndex = -1;
int game1ResolvedReplies = 0;
int game1NextReplyIndex = 0;
int game1Lives = GAME1_START_LIVES;
int game1Score = 0;
int game1HighScore = 0;
int game1BestAtStart = 0;
int[] gameModeHighScores = {0, 0, 0};
int game1ModeIndex = 0;
int game1Frames = 0;
int game1ElapsedMs = 0;
int game1LastTickAt = 0;
int game1Combo = 0;
int game1Stamps = 0;
int game1Passes = 0;
int game1SpawnCooldown = 0;
int game1IncomingStartedAt = 0;
int game1NoticeUntil = 0;
float game1Shake = 0;
boolean game1Started = false;
boolean game1Starting = false;
int game1StartAt = 0;
int game1EndedAt = 0;
boolean game1GameOver = false;
boolean game1GameClear = false;
boolean game1NewRecord = false;
boolean game1Paused = false;
boolean game1NoticeGood = true;
String game1Notice = "";
String game1LastMiss = "";
float game1Speed = GAME1_INITIAL_SPEED;
Game1ConversationData currentGame1Conversation;

class Game1ReplyData {
  String body;
  boolean isMaruhara;

  Game1ReplyData(String body, boolean isMaruhara) {
    this.body = body;
    this.isMaruhara = isMaruhara;
  }
}

class Game1ConversationData {
  String incomingText;
  Game1ReplyData[] replies;

  Game1ConversationData(String incomingText, Game1ReplyData[] replies) {
    this.incomingText = incomingText;
    this.replies = replies;
  }
}

class Game1Bubble {
  Game1ReplyData data;
  float x, y, w, vx;
  int stampFrames = 0;
  int flyDirection = 1;
  boolean stamped = false;
  boolean judged = false;
  boolean bad = false;

  Game1Bubble(Game1ReplyData data) {
    this.data = data;
    textSize(GAME1_BUBBLE_FONT_SIZE);
    w = textWidth(data.body) + GAME1_BUBBLE_FONT_SIZE
      + GAME1_BUBBLE_PADDING * 2;
    x = random(35, width - w - 35);
    y = height + 10;
    flyDirection = x + w / 2 < width / 2 ? -1 : 1;
  }

  float maruX() {
    textSize(GAME1_BUBBLE_FONT_SIZE);
    return x + GAME1_BUBBLE_PADDING + textWidth(data.body)
      + GAME1_BUBBLE_FONT_SIZE * 0.5;
  }

  float maruY() {
    return y + GAME1_BUBBLE_HEIGHT / 2;
  }

  void update(float speed) {
    y -= speed;

    if (stamped) {
      stampFrames++;
      if (!bad && stampFrames > GAME1_STAMP_HOLD) {
        vx = vx * 1.15 + flyDirection * 0.6;
        x += vx;
      }
    }
  }

  void display() {
    float shakeX = bad && stampFrames < 20 ? random(-3, 3) : 0;
    float bubbleY = y;

    pushStyle();
    stroke(bad ? color(210, 40, 40) : game1BubbleOutlineColor());
    strokeWeight(stamped ? 3 : 2);
    if (stamped) {
      fill(bad ? color(255, 205, 205) : color(255, 246, 185));
    } else {
      fill(255);
    }
    rect(x + shakeX, bubbleY, w, GAME1_BUBBLE_HEIGHT, 18);
    triangle(x + w - 34 + shakeX, bubbleY + GAME1_BUBBLE_HEIGHT,
             x + w - 18 + shakeX, bubbleY + GAME1_BUBBLE_HEIGHT,
             x + w - 24 + shakeX, bubbleY + GAME1_BUBBLE_HEIGHT + 12);

    fill(50);
    textAlign(LEFT, CENTER);
    textSize(GAME1_BUBBLE_FONT_SIZE);
    text(data.body, x + GAME1_BUBBLE_PADDING + shakeX,
         bubbleY + GAME1_BUBBLE_HEIGHT / 2);

    float periodX = x + GAME1_BUBBLE_PADDING + textWidth(data.body);
    float markX = periodX + GAME1_BUBBLE_FONT_SIZE * 0.5 + shakeX;
    float markY = bubbleY + GAME1_BUBBLE_HEIGHT / 2;

    if (stamped) {
      float scale = 1 + max(0, 10 - stampFrames) * 0.15;
      pushMatrix();
      translate(markX, markY);
      scale(scale);
      stroke(bad ? color(210, 40, 40) : game1AccentColor());
      strokeWeight(3);
      noFill();
      ellipse(0, 0, 68, 68);
      noStroke();
      fill(bad ? color(210, 40, 40) : game1AccentColor());
      textAlign(CENTER, CENTER);
      textSize(46);
      text("！", 0, -3);
      popMatrix();

    } else {
      fill(game1AccentColor());
      textAlign(LEFT, CENTER);
      textSize(GAME1_BUBBLE_FONT_SIZE);
      text("。", periodX + shakeX, markY);

      if (!judged && y > GAME1_LINE_Y
          && dist(mouseX, mouseY, markX, markY) < GAME1_STAMP_HIT_RADIUS) {
        noFill();
        stroke(game1HoverColor());
        strokeWeight(3);
        float radius = 82 + sin(frameCount * 0.3) * 5;
        ellipse(markX, markY, radius, radius);
      }
    }
    popStyle();
  }
}

void GAME1() {
  if (!game1Started) {
    startGame1();
  }

  if (game1Starting) {
    drawGame1Background();
    drawGame1Header();
    if (millis() - game1StartAt < GAME1_START_WAIT_MS) {
      drawGame1WaitOverlay("ゲーム開始…");
      return;
    }
    game1Starting = false;
    game1LastTickAt = millis();
    return;
  }

  if (!game1Paused && !game1GameOver && !game1GameClear) {
    game1Frames++;
  }
  int now = millis();
  if (!game1Paused && !game1GameOver && !game1GameClear) {
    game1ElapsedMs += now - game1LastTickAt;
  }
  game1LastTickAt = now;
  game1Speed = min(getGameMaxMessageSpeed(),
    getGameInitialMessageSpeed()
      + game1Frames / float(getGameSpeedRampFrames())
      * getGameSpeedRampAmount());

  drawGame1Background();
  drawGame1Header();

  if (game1GameClear) {
    if (millis() - game1EndedAt < GAME1_END_WAIT_MS) {
      drawGame1WaitOverlay("結果を準備中…");
      return;
    }
    drawGame1ClearScreen();
    return;
  }
  if (game1GameOver) {
    if (millis() - game1EndedAt < GAME1_END_WAIT_MS) {
      drawGame1WaitOverlay("結果を準備中…");
      return;
    }
    drawGame1GameOverScreen();
    return;
  }

  drawGame1IncomingMessage(currentGame1Conversation.incomingText);
  drawGame1SendLine();

  if (game1Paused) {
    drawGame1BubblesWithoutMoving();
    drawGame1PauseOverlay();
    return;
  }

  int spawnInterval = max(24, int(getGameMessageSpawnGap() / game1Speed));

  if (game1NextReplyIndex < currentGame1Conversation.replies.length) {
    if (game1SpawnCooldown <= 0) {
      game1Bubbles.add(new Game1Bubble(
        currentGame1Conversation.replies[game1NextReplyIndex]
      ));
      game1NextReplyIndex++;
      game1SpawnCooldown = spawnInterval;
    } else {
      game1SpawnCooldown--;
    }
  }

  clip(0, GAME1_LINE_Y, width, height - GAME1_LINE_Y);
  pushMatrix();
  if (game1Shake > 0) {
    translate(random(-game1Shake, game1Shake), random(-game1Shake, game1Shake));
    game1Shake *= 0.85;
  }
  for (int i = game1Bubbles.size() - 1; i >= 0; i--) {
    Game1Bubble bubble = game1Bubbles.get(i);
    bubble.update(game1Speed);

    if (!bubble.judged && bubble.y <= GAME1_LINE_Y) {
      bubble.judged = true;
      game1ResolvedReplies++;
      if (bubble.data.isMaruhara) {
        missGame1("マルハラ発生…「" + bubble.data.body + "。」");
      } else {
        game1Passes++;
        game1Score += 300;
        updateGame1HighScore();
        showGame1Notice("見切り！ +300", true);
      }
    }

    bubble.display();
    if (bubble.y < -GAME1_BUBBLE_HEIGHT - 20
        || bubble.x < -bubble.w || bubble.x > width) {
      game1Bubbles.remove(i);
    }
  }
  popMatrix();
  noClip();

  checkGame1EndCondition();

  drawGame1Notice();
  drawClickEffects();

  // 返信セットを送り終えたら、待ち時間なしで次の相手のメッセージへ
  if (!game1GameOver && !game1GameClear
      && game1NextReplyIndex >= currentGame1Conversation.replies.length
      && game1ResolvedReplies >= currentGame1Conversation.replies.length) {
    startNextGame1Conversation();
  }

  if (game1GameClear) {
    if (millis() - game1EndedAt >= GAME1_END_WAIT_MS) {
      drawGame1ClearScreen();
    } else {
      drawGame1WaitOverlay("結果を準備中…");
    }
  } else if (game1GameOver) {
    if (millis() - game1EndedAt >= GAME1_END_WAIT_MS) {
      drawGame1GameOverScreen();
    } else {
      drawGame1WaitOverlay("結果を準備中…");
    }
  }
}

// クリアとゲームオーバーの条件をここでまとめて判定する
void checkGame1EndCondition() {
  if (game1Lives <= 0) {
    if (!game1GameOver) game1EndedAt = millis();
    game1GameOver = true;
  } else if (game1ElapsedMs >= GAME1_DURATION_MS) {
    if (!game1GameClear) game1EndedAt = millis();
    game1GameClear = true;
  }
}

void startGame1() {
  game1ConversationIndex = -1;
  game1ModeIndex = getGame1ModeIndex();
  game1HighScore = gameModeHighScores[game1ModeIndex];
  game1Frames = 0;
  game1ElapsedMs = 0;
  game1LastTickAt = millis();
  game1Lives = GAME1_START_LIVES;
  game1Score = 0;
  game1BestAtStart = game1HighScore;
  game1NewRecord = false;
  game1Combo = 0;
  game1Stamps = 0;
  game1Passes = 0;
  game1GameOver = false;
  game1GameClear = false;
  game1Starting = true;
  game1StartAt = millis();
  game1EndedAt = 0;
  game1Paused = false;
  game1Started = true;
  game1LastMiss = "";
  game1Notice = "";
  game1NoticeUntil = 0;
  game1Shake = 0;
  game1Bubbles.clear();
  rings.clear();
  sparks.clear();
  game1Speed = getGameInitialMessageSpeed();
  startNextGame1Conversation();
}

void drawGame1WaitOverlay(String message) {
  pushStyle();
  noStroke();
  fill(255, 225);
  rect(0, 82, width, height - 82);
  fill(45);
  textAlign(CENTER, CENTER);
  textSize(34);
  text(message, width / 2, height / 2 - 35);
  drawLoadingSpinner(width / 2, height / 2 + 35);
  popStyle();
}

void startNextGame1Conversation() {
  Game1ConversationData[] conversations = getGame1Conversations();
  int nextIndex = int(random(conversations.length));
  while (conversations.length > 1 && nextIndex == game1ConversationIndex) {
    nextIndex = int(random(conversations.length));
  }

  game1ConversationIndex = nextIndex;
  currentGame1Conversation = conversations[game1ConversationIndex];
  game1NextReplyIndex = 0;
  game1ResolvedReplies = 0;
  game1SpawnCooldown = 0;
  game1IncomingStartedAt = millis();
}

Game1ConversationData[] getGame1Conversations() {
  if (game1ModeIndex == 1) return game2Conversations;
  if (game1ModeIndex == 2) return game3Conversations;
  return game1Conversations;
}

float getGameInitialMessageSpeed() {
  if (game1ModeIndex == 1) return GAME2_INITIAL_MESSAGE_SPEED;
  if (game1ModeIndex == 2) return GAME3_INITIAL_MESSAGE_SPEED;
  return GAME1_INITIAL_SPEED;
}

float getGameMaxMessageSpeed() {
  if (game1ModeIndex == 1) return GAME2_MAX_MESSAGE_SPEED;
  if (game1ModeIndex == 2) return GAME3_MAX_MESSAGE_SPEED;
  return GAME1_MAX_SPEED;
}

float getGameSpeedRampAmount() {
  if (game1ModeIndex == 1) return GAME2_SPEED_RAMP_AMOUNT;
  if (game1ModeIndex == 2) return GAME3_SPEED_RAMP_AMOUNT;
  return GAME1_SPEED_RAMP;
}

int getGameSpeedRampFrames() {
  if (game1ModeIndex == 1) return GAME2_SPEED_RAMP_FRAMES;
  if (game1ModeIndex == 2) return GAME3_SPEED_RAMP_FRAMES;
  return GAME1_SPEED_RAMP_FRAMES;
}

int getGameMessageSpawnGap() {
  if (game1ModeIndex == 1) return GAME2_MESSAGE_SPAWN_GAP;
  if (game1ModeIndex == 2) return GAME3_MESSAGE_SPAWN_GAP;
  return GAME1_SPAWN_GAP;
}

void updateGame1HighScore() {
  if (game1Score > game1HighScore) {
    game1HighScore = game1Score;
    gameModeHighScores[game1ModeIndex] = game1HighScore;
    if (game1HighScore > game1BestAtStart) {
      game1NewRecord = true;
    }
  }
}

int getGame1ModeIndex() {
  if (gameState.equals("GAME2")) return 1;
  if (gameState.equals("GAME3")) return 2;
  return 0;
}

int game1AccentColor() {
  if (gameState.equals("GAME2")) return color(35, 125, 190);
  if (gameState.equals("GAME3")) return color(165, 85, 185);
  return STAMP_COLOR;
}

int game1HoverColor() {
  if (gameState.equals("GAME2")) return color(80, 175, 230);
  if (gameState.equals("GAME3")) return color(205, 130, 220);
  return STAMP_HOVER_COLOR;
}

int game1BubbleOutlineColor() {
  if (gameState.equals("GAME2")) return color(40, 75, 100);
  if (gameState.equals("GAME3")) return color(85, 60, 95);
  return color(60, 45, 50);
}

void drawGame1Background() {
  textSize(24);
  if (gameState.equals("GAME2")) {
    background(239, 247, 251);
  } else if (gameState.equals("GAME3")) {
    background(248, 243, 250);
  } else {
    background(247, 248, 249);
  }

  // 画面下の淡いテーブル色で、チャット画面の明るさを保つ
  noStroke();
  if (gameState.equals("GAME2")) {
    fill(220, 235, 242, 150);
  } else if (gameState.equals("GAME3")) {
    fill(237, 225, 241, 150);
  } else {
    fill(232, 237, 240, 150);
  }
  quad(0, height - 220, width, height - 260,
       width, height, 0, height);
}

void drawGame1Header() {
  noStroke();
  fill(255);
  rect(0, 0, width, 82);
  stroke(195);
  strokeWeight(2);
  line(0, 82, width, 82);

  drawGame1HeaderPortrait(STAGE_HEADER_LEFT_IMAGE_INDEX[game1ModeIndex], 50, 41);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(30);
  text("BEST " + game1HighScore, width / 2, 41);
  if (game1NewRecord) {
    fill(230, 60, 100);
    textAlign(LEFT, CENTER);
    textSize(18);
    text("NEW!", width / 2 + 125, 41);
  }

  textAlign(LEFT, CENTER);
  textSize(20);
  text("SCORE " + game1Score, 105, 27);
  text(game1Combo + " コンボ", 105, 59);
  text("SPEED ×" + nf(game1Speed, 1, 1), 300, 59);
  int secondsLeft = max(0, int(ceil(
    (GAME1_DURATION_MS - game1ElapsedMs) / 1000.0
  )));
  text("TIME " + secondsLeft, 300, 27);
  if (game1Combo >= GAME1_FEVER_COMBO) {
    fill(230, 60, 100);
    text("FEVER！", 220, 59);
  }

  for (int i = 0; i < GAME1_START_LIVES; i++) {
    drawGame1Heart(width - 335 + i * 42, 41, i < game1Lives);
  }

  drawGame1HeaderPortrait(
    STAGE_HEADER_RIGHT_IMAGE_INDEX[game1ModeIndex], width - 45, 41
  );
}

void drawGame1HeaderPortrait(int imageIndex, float x, float y) {
  if (imageIndex < 0 || imageIndex >= images.length
      || images[imageIndex] == null) return;

  pushStyle();
  imageMode(CENTER);
  image(images[imageIndex], x, y, 56, 62);
  popStyle();
}

void drawGame1IncomingMessage(String message) {
  float x = 50;
  float y = 96;
  float bubbleH = 72;
  textSize(38);

  int elapsed = millis() - game1IncomingStartedAt;
  String visibleMessage = message;
  if (elapsed < GAME1_INCOMING_TYPE_MS) {
    int visibleChars = int(map(elapsed, 0, GAME1_INCOMING_TYPE_MS,
                               1, message.length()));
    visibleChars = constrain(visibleChars, 1, message.length());
    visibleMessage = message.substring(0, visibleChars);
  }
  float bubbleW = min(width - 100,
                      max(760, textWidth(visibleMessage) + 78));

  noStroke();
  if (gameState.equals("GAME2")) {
    fill(190, 225, 245);
  } else if (gameState.equals("GAME3")) {
    fill(230, 205, 240);
  } else {
    fill(177, 242, 165);
  }
  rect(x, y, bubbleW, bubbleH, 16);
  triangle(x + 20, y, x + 44, y, x + 30, y - 16);

  fill(0);
  textAlign(LEFT, CENTER);
  textSize(38);
  text(visibleMessage, x + 22, y + bubbleH / 2);
}

void drawGame1SendLine() {
  stroke(game1AccentColor());
  strokeWeight(3);
  strokeCap(SQUARE);

  float dashLength = 11;
  float gap = 9;
  for (float x = 22; x < width - 22; x += dashLength + gap) {
    line(x, GAME1_LINE_Y, min(x + dashLength, width - 22), GAME1_LINE_Y);
  }
}

void drawGame1BubblesWithoutMoving() {
  clip(0, GAME1_LINE_Y, width, height - GAME1_LINE_Y);
  for (Game1Bubble bubble : game1Bubbles) {
    bubble.display();
  }
  noClip();
}

void missGame1(String reason) {
  game1Lives--;
  game1Combo = 0;
  game1LastMiss = reason;
  game1Shake = 8;
  game1NoticeGood = false;
  showGame1Notice(reason, false);
}

void showGame1Notice(String message, boolean good) {
  game1Notice = message;
  game1NoticeGood = good;
  game1NoticeUntil = millis() + 1200;
}

void drawGame1Notice() {
  if (millis() >= game1NoticeUntil || game1Notice.length() == 0) {
    return;
  }

  noStroke();
  int accent = game1AccentColor();
  fill(game1NoticeGood
    ? color(red(accent), green(accent), blue(accent), 225)
    : color(200, 40, 50, 225));
  rect(300, 178, width - 600, 38, 18);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(18);
  text(game1Notice, width / 2, 197);
}

// クリア時に追加したい演出や処理は、この関数に書く
void drawGame1ClearScreen() {
  drawGame1ResultScreen(true);
}

// ゲームオーバー時に追加したい演出や処理は、この関数に書く
void drawGame1GameOverScreen() {
  drawGame1ResultScreen(false);
}



void drawGame1PauseOverlay() {
  noStroke();
  fill(0, 130);
  rect(0, 0, width, height);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(48);
  text("一時停止", width / 2, height / 2 - 25);
  textSize(22);
  text("Pキーで再開", width / 2, height / 2 + 30);
}

void drawGame1SimpleFace(float cx, float cy) {
  pushStyle();
  noStroke();
  fill(245, 215, 185);
  ellipse(cx, cy, 48, 52);
  fill(50);
  ellipse(cx - 8, cy - 2, 4, 5);
  ellipse(cx + 8, cy - 2, 4, 5);
  noFill();
  stroke(90, 45, 45);
  strokeWeight(2);
  arc(cx, cy + 8, 14, 8, 0, PI);
  popStyle();
}

void drawGame1Heart(float cx, float cy, boolean filled) {
  pushStyle();
  pushMatrix();
  translate(cx, cy);
  scale(1.2);
  if (filled) {
    fill(230, 70, 90);
    noStroke();
  } else {
    noFill();
    stroke(190);
    strokeWeight(2);
  }
  beginShape();
  vertex(0, 11);
  bezierVertex(-24, -3, -15, -20, 0, -8);
  bezierVertex(15, -20, 24, -3, 0, 11);
  endShape(CLOSE);
  popMatrix();
  popStyle();
}

void game1StampAt(float x, float y) {
  int bestIndex = -1;
  float closestDistance = GAME1_STAMP_HIT_RADIUS;

  for (int i = 0; i < game1Bubbles.size(); i++) {
    Game1Bubble bubble = game1Bubbles.get(i);
    if (bubble.judged || bubble.y <= GAME1_LINE_Y) continue;

    float distance = dist(x, y, bubble.maruX(), bubble.maruY());
    if (distance < closestDistance) {
      closestDistance = distance;
      bestIndex = i;
    }
  }

  if (bestIndex < 0) {
    return;
  }

  Game1Bubble target = game1Bubbles.get(bestIndex);
  target.judged = true;
  game1ResolvedReplies++;
  target.stamped = true;
  target.stampFrames = 0;
  target.flyDirection = target.x + target.w / 2 < width / 2 ? -1 : 1;
  spawnClickEffect(target.maruX(), target.maruY(), false);

  if (target.data.isMaruhara) {
    game1Combo++;
    game1Stamps++;
    int gain = (100 + min(game1Combo - 1, 20) * 30)
      * (game1Combo >= GAME1_FEVER_COMBO ? 2 : 1);
    game1Score += gain;
    updateGame1HighScore();
    game1NoticeGood = true;
    showGame1Notice("ナイス判断！ +" + gain, true);

    if (game1Combo == GAME1_FEVER_COMBO) {
      showGame1Notice("FEVER！！ 得点2倍", true);
    }
    if (game1Combo % 15 == 0 && game1Lives < GAME1_START_LIVES) {
      game1Lives++;
    }
  } else {
    target.bad = true;
    missGame1("その返信は「。」のままが自然");
  }
}

void game1MousePressed() {
  if (game1Paused) return;

  if (game1GameOver || game1GameClear) {
    return;
  }

  game1StampAt(mouseX, mouseY);
}

