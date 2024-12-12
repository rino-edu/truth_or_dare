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
        title: const Text(
          'Правда или Действие',
          style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w500
          ),
        ),
        backgroundColor: const Color(0xff6063fa),
        foregroundColor: Colors.white,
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
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              Color(0xfffd627d),
              Color(0xff6063fa),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Игрок:',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  color: Colors.white                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Container(
                width: 200,
                height: 100,
                alignment: AlignmentDirectional.center,
                decoration: BoxDecoration(
                  color: const Color(0xff6063fa),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xfffd627d),
                    width: 3
                  ),
                ),
                child: Text(
                  gameProvider.currentPlayerName,
                  style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white                ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final question = gameProvider.getRandomQuestion(true);
                          _speakQuestion(context, voiceProvider, question.text);
                          _showAnimatedDialog(context, "Правда", question.text);
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Правда',
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white                ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    SizedBox(width: 15,),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final question = gameProvider.getRandomQuestion(false);
                          _speakQuestion(context, voiceProvider, question.text);
                          _showAnimatedDialog(context, "Действие", question.text);
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Действие',
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white                ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
/*              ElevatedButton(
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
              ),*/
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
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
                    label: const Text(
                      'Случайный выбор',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff6063fa)
                      ),
                      textAlign: TextAlign.start,
                    ),
                    icon: const Icon(
                      Icons.question_mark,
                      size: 26,
                      color: Color(0xff6063fa),
                    ),
                    iconAlignment: IconAlignment.end,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      gameProvider.nextPlayer();
                    },
                    label: const Text(
                      'Следующий игрок',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff6063fa)
                      ),
                      textAlign: TextAlign.start,
                    ),
                    icon: const Icon(
                      Icons.next_plan_outlined,
                      size: 26,
                      color: Color(0xff6063fa),
                    ),
                    iconAlignment: IconAlignment.end,
                  ),
                ),
              ),
            ],
          ),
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
