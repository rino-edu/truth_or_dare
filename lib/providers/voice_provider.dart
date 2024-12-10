import 'package:flutter_tts/flutter_tts.dart';

class VoiceProvider {
  final FlutterTts _tts = FlutterTts();

  VoiceProvider() {
    _initializeTts();
  }

  void _initializeTts() async {
    // Настраиваем параметры речи
    await _tts.setLanguage('ru-RU'); // Русский язык
    await _tts.setSpeechRate(0.5); // Скорость речи (0.0 - 1.0)
    await _tts.setVolume(0.5); // Громкость
    await _tts.setPitch(1.0); // Высота голоса (0.5 - 2.0)
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }
}
