import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:truth_or_dare/providers/game_provider.dart';
import 'package:truth_or_dare/providers/settings_provider.dart';
import 'package:truth_or_dare/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final gameProvider = GameProvider();
  await gameProvider.loadCustomQuestions();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const TruthOrDareApp(),
    ),
  );
}

class TruthOrDareApp extends StatelessWidget {
  const TruthOrDareApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Правда или Действие',
      theme: ThemeData(
        brightness: settingsProvider.isDarkTheme ? Brightness.dark : Brightness.light,
      ),
      home: const HomeScreen(),
    );
  }
}