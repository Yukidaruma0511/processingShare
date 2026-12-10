import javax.sound.midi.*;
import processing.serial.*;

// ---- MIDI音源 ----
MidiChannel[] ch;
final int[] SCALE = {0, 2, 4, 7, 9};

// ---- Arduino（ハンコ型コントローラー）----
final int PORT_INDEX = 0;   // Serial.list() の何番目か（起動時にコンソールへ一覧を表示）
final int BAUD = 9600;      // Arduino側の Serial.begin() と合わせる
Serial port;
boolean stampRequest = false; // 「1」を受信したら true

void initSound() {
  try { // Java標準のMIDI音源（追加ライブラリ不要）
    Synthesizer synth = MidiSystem.getSynthesizer();
    synth.open();
    ch = synth.getChannels();
    ch[0].programChange(9);  // グロッケン
    ch[1].programChange(38); // 低音シンセ
  } catch (Exception e) {
    println("音は出ません: " + e);
  }
}

void initSerial() {
  println("--- シリアルポート一覧 ---");
  printArray(Serial.list());
  try {
    port = new Serial(this, Serial.list()[PORT_INDEX], BAUD);
    port.clear();
  } catch (Exception e) {
    println("Arduinoに接続できません（スペースキーで代用できます）: " + e);
  }
}

// 受信バッファを読み、「1」が来ていたら押印リクエストを立てる
void pollSerial() {
  if (port == null) return;
  while (port.available() > 0) {
    int c = port.read();
    if (c == '1') stampRequest = true;
  }
}

void note(int c, int n, int vel) {
  if (ch != null && ch[c] != null) ch[c].noteOn(n, vel);
}

void keyPressed() {
  if ((key == 'p' || key == 'P') && scene == PLAY) setPause(!paused);
  if (key == ' ') stampRequest = true; // Arduinoなしで試す用
}