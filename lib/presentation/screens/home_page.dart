import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../helper.dart/services/voice_service.dart';

class HomePage extends StatefulWidget {
  final Function(int) onSelect;
  const HomePage({super.key, required this.onSelect});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final stt.SpeechToText _speech = stt.SpeechToText();

  @override
  void initState() {
    super.initState();
    _startVoiceGuidance();
  }

  void _startVoiceGuidance() async {
    await VoiceService.speak(
      "لو حابب التعرف على العملات قول عملة، لو حابب التعرف على الأجسام قول أجسام، لو حابب قراءة نص قول نص.",
    );
    bool available = await _speech.initialize();
    if (available) {
      _speech.listen(
        onResult: (val) {
          String text = val.recognizedWords.toLowerCase();
          if (text.contains("عملة")) {
            widget.onSelect(1);
          } else if (text.contains("أجسام") || text.contains("أشياء")) {
            widget.onSelect(2);
          } else if (text.contains("نص")) {
            widget.onSelect(3);
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Sanad",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),
            const Text(
              "Select Mode",
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
            const SizedBox(height: 30),
            _buildCard(
              "Currency Mode",
              "Identify currency",
              Icons.money,
              1,
              const Color(0xFFE3F2FD),
            ),
            _buildCard(
              "Object Mode",
              "Recognize objects",
              Icons.category,
              2,
              const Color(0xFFF3E5F5),
            ),
            _buildCard(
              "Read Text Mode",
              "Read printed text",
              Icons.text_snippet,
              3,
              const Color(0xFFFFF3E0),
            ),
            const Spacer(),
            const Text(
              "Listening for command...",
              style: TextStyle(color: Colors.grey),
            ),
            _buildWaves(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    String title,
    String desc,
    IconData icon,
    int index,
    Color color,
  ) {
    return GestureDetector(
      onTap: () => widget.onSelect(index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1A237E), size: 35),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                ),
                Text(desc, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaves() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        8,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 3,
          height: (i % 2 == 0) ? 30 : 15,
          color: const Color(0xFF1A237E),
        ),
      ),
    );
  }
}
