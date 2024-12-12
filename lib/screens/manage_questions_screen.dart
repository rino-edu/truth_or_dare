import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../models/question.dart';
import 'add_question_screen.dart';

class ManageQuestionsScreen extends StatelessWidget {
  const ManageQuestionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final theme = Theme.of(context);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Управление вопросами',
          style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w500
          ),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      bottomSheet: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddQuestionScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: isDarkTheme ? Colors.black : Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isDarkTheme ? Colors.white : Colors.green,
                width: 2,
              )
            ),
          ),
          child: const Text('Добавить вопрос', style: const TextStyle(fontSize: 20)),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              theme.colorScheme.secondaryContainer,
              theme.colorScheme.primaryContainer,
            ],
          ),
        ),
        child: ListView.builder(
          itemCount: gameProvider.allQuestions.length,
          itemBuilder: (context, index) {
            final question = gameProvider.allQuestions[index];

            // Показываем только пользовательские вопросы
            if (!question.isCustom) return const SizedBox.shrink();

            return ListTile(
              title: Text(
                question.text,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
              subtitle: Text(
                question.isTruth ? 'Правда' : 'Действие',
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xffe8e8e8),
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue, size: 28,),
                    onPressed: () {
                      _showEditDialog(context, gameProvider, question, index);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red, size: 28,),
                    onPressed: () {
                      _showDeleteDialog(context, gameProvider, index);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, GameProvider gameProvider, Question question, int index) {
    final TextEditingController controller = TextEditingController(text: question.text);
    bool isTruth = question.isTruth;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Редактировать вопрос'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Вопрос или задание',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text('Действие'),
                      Switch(
                        value: isTruth,
                        onChanged: (value) {
                          setState(() {
                            isTruth = value;
                          });
                        },
                      ),
                      const Text('Правда'),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                  },
                  child: const Text('Отмена'),
                ),
                TextButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      gameProvider.updateQuestion(index, controller.text, isTruth);
                      Navigator.pop(ctx);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Введите текст вопроса!')),
                      );
                    }
                  },
                  child: const Text('Сохранить'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, GameProvider gameProvider, int index) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Удалить вопрос'),
          content: const Text('Вы уверены, что хотите удалить этот вопрос?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: const Text('Отмена'),
            ),
            TextButton(
              onPressed: () {
                gameProvider.deleteQuestion(index);
                Navigator.pop(ctx);
              },
              child: const Text('Удалить'),
            ),
          ],
        );
      },
    );
  }
}