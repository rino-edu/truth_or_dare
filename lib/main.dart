import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:truth_or_dare/providers/game_provider.dart';
import 'package:truth_or_dare/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final gameProvider = GameProvider();
  await gameProvider.loadCustomQuestions();

  runApp(
    ChangeNotifierProvider(
      create: (_) => gameProvider,
      child: const TruthOrDareApp(),
    ),
  );
}

class TruthOrDareApp extends StatelessWidget {
  const TruthOrDareApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Правда или Действие',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}