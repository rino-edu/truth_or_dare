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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Правда или Действие'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: playerController,
              decoration: const InputDecoration(
                labelText: 'Имя игрока',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (playerController.text.isNotEmpty) {
                  gameProvider.addPlayer(playerController.text);
                  playerController.clear();
                }
              },
              child: const Text('Добавить игрока'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: gameProvider.players.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(gameProvider.players[index].name),
                  );
                },
              ),
            ),
            ElevatedButton(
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
              child: const Text('Начать игру'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddQuestionScreen(),
                  ),
                );
              },
              child: const Text('Добавить вопрос'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ManageQuestionsScreen(),
                  ),
                );
              },
              child: const Text('Управление вопросами'),
            ),
          ],
        ),
      ),
    );
  }
}
