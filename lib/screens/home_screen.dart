import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:truth_or_dare/screens/settings_screen.dart';
import '../providers/game_provider.dart';
import 'add_question_screen.dart';
import 'game_screen.dart';
import 'manage_questions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final TextEditingController playerController = TextEditingController();
    final theme = Theme.of(context);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // Скрыть клавиатуру
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
              'Правда или Действие',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w500
            ),
          ),
          backgroundColor: theme.primaryColor,
          foregroundColor: theme.colorScheme.onPrimary,
          actions: [
            IconButton(
              icon: const Icon(
                Icons.settings,
                size: 26,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsScreen()),
                );
              },
            ),
          ],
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
              )
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: playerController,
                  style: TextStyle(
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Имя игрока',
                    labelStyle: TextStyle(
                      color: theme.colorScheme.secondary,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 2
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 5,
                  ),
                  onPressed: () {
                    if (playerController.text.isNotEmpty) {
                      gameProvider.addPlayer(playerController.text);
                      playerController.clear();
                    }
                  },
                  child: const Text(
                    'Добавить игрока',
                    style: const TextStyle(
                        fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.dividerColor),
                      borderRadius: BorderRadius.circular(10),
                      color: theme.cardColor,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    child: ListView.builder(
                      itemCount: gameProvider.players.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                theme.colorScheme.primary.withOpacity(0.5),
                                theme.colorScheme.secondary.withOpacity(0.5),
                              ],
                            ),
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          child: ListTile(
                            title: Text(
                                gameProvider.players[index].name,
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w500
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                Icons.close,
                                color: theme.colorScheme.onPrimary,
                              ),
                              onPressed: () {
                                gameProvider.removePlayer(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildFullWidthButton(
                  context,
                  label: 'Начать игру',
                  color: isDarkTheme ? Colors.black : Colors.green,
                  onPressed: () {
                    if (gameProvider.players.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GameScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Добавьте хотя бы одного игрока!')),
                      );
                    }
                  },
                ),
                const SizedBox(height: 10),
                _buildFullWidthButton(
                  context,
                  label: 'Добавить вопрос',
                  color: isDarkTheme ? Colors.black : Colors.blue,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddQuestionScreen()),
                    );
                  },
                ),
                const SizedBox(height: 10),
                _buildFullWidthButton(
                  context,
                  label: 'Управление вопросами',
                  color: isDarkTheme ? Colors.black : Colors.orange,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ManageQuestionsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFullWidthButton(BuildContext context,
      {required String label, required Color color, required VoidCallback onPressed}) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isDarkTheme ? Colors.white : color,
            width: 2,
          )
        ),
      ),
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(fontSize: 20)),
    );
  }
}