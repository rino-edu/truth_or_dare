import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../providers/voice_provider.dart';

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
                _speakQuestion(voiceProvider, question.text);
                _showQuestionDialog(context, question.text);
              },
              child: const Text('Правда'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final question = gameProvider.getRandomQuestion(false);
                _speakQuestion(voiceProvider, question.text);
                _showQuestionDialog(context, question.text);
              },
              child: const Text('Действие'),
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

  void _showQuestionDialog(BuildContext context, String question) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Задание'),
          content: Text(question),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('ОК'),
            ),
          ],
        );
      },
    );
  }

  void _speakQuestion(VoiceProvider voiceProvider, String question) {
    voiceProvider.speak(question);
  }
}
