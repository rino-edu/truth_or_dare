import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/voice_provider.dart';
import '../widgets/animated_question_dialog.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final voiceProvider = VoiceProvider();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Правда или Действие'),
        actions: [
          IconButton(
            onPressed: () {
              // Перезапуск игры
              gameProvider.resetGame();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Игрок: ${gameProvider.currentPlayerName}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final question = gameProvider.getRandomQuestion(true);
                _speakQuestion(context, voiceProvider, question.text);
                _showAnimatedDialog(context, "Правда", question.text);
              },
              child: const Text('Правда'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final question = gameProvider.getRandomQuestion(false);
                _speakQuestion(context, voiceProvider, question.text);
                _showAnimatedDialog(context, "Действие", question.text);
              },
              child: const Text('Действие'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                final isTruth = Random().nextBool(); // Случайный выбор
                final question = gameProvider.getRandomQuestion(isTruth);
                _speakQuestion(context, voiceProvider, question.text);
                _showAnimatedDialog(
                  context,
                  isTruth ? "Правда" : "Действие",
                  question.text,
                );
              },
              child: const Text('Случайный выбор'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                gameProvider.nextPlayer();
              },
              child: const Text('Следующий игрок'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAnimatedDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AnimatedQuestionDialog(
          title: title,
          content: content,
          onClose: () {
            Navigator.of(ctx).pop();
          },
        );
      },
    );
  }

  void _speakQuestion(BuildContext context, VoiceProvider voiceProvider, String question) {
    final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
    if (settingsProvider.isVoiceEnabled) {
      voiceProvider.speak(question);
    }
  }
}
