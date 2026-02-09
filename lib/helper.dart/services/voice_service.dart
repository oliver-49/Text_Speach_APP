// lib/services/voice_service.dart
import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> speak(String text) async {
    await _tts.stop(); // إيقاف الصوت الحالي فوراً (هذا سر السرعة)
    await _tts.setLanguage("ar-SA");
    await _tts.speak(text);
  }
}
