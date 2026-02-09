import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> init() async {
    await _tts.setLanguage("ar-SA"); // ضبط اللغة للعربية
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.5); // سرعة متوسطة لتناسب المكفوفين
  }

  static Future<void> speak(String text) async {
    await _tts.stop(); // توقف عن أي نطق قديم قبل البدء بالجديد
    await _tts.speak(text);
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}
