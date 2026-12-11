// GAME2専用の会話データ。内容はこの配列を書き換えてください。

// ヘッダー左右の顔画像は StageTheme.pde でステージ別に設定する。

// GAME2の返信が上がる速度と、次の返信が出る間隔。
float GAME2_INITIAL_MESSAGE_SPEED = 2.2;
float GAME2_MAX_MESSAGE_SPEED = 5.0;
float GAME2_SPEED_RAMP_AMOUNT = 0.6;
int GAME2_SPEED_RAMP_FRAMES = 900;
int GAME2_MESSAGE_SPAWN_GAP = 180;

Game1ConversationData[] game2Conversations = {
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
void GAME2() {
  GAME1();

  // 画面内に追加画像を表示する場合の例。
  // PImage game2Image = images[IMG_GAME2];
  // if (game2Image != null) image(game2Image, x, y, w, h);
}
