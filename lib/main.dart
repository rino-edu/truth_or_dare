import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:truth_or_dare/providers/game_provider.dart';
import 'package:truth_or_dare/providers/settings_provider.dart';
import 'package:truth_or_dare/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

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

    // Светлая тема
    final lightTheme = ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xff6063fa), // Основной цвет для светлой темы
      colorScheme: const ColorScheme.light(
        primary: Color(0xff6063fa), // Основной цвет (кнопки, AppBar)
        onPrimary: Colors.white,    // Цвет текста на кнопках и AppBar
        secondary: Color(0xfffd627d), // Дополнительный цвет
        onSecondary: Colors.white,   // Цвет текста на дополнительном фоне
        secondaryContainer: Color(0xfffd627d), // Светлый фон для градиента
        primaryContainer: Color(0xff6063fa), // Фон приложения
        surface: Colors.white,         // Фон карточек
        onSurface: Colors.black,       // Цвет текста на карточках
        error: Colors.red,             // Цвет для ошибок
        onError: Colors.white,         // Цвет текста на фоне ошибки
      ),
      cardColor: Colors.white, // Цвет фона карточек
      dividerColor: Colors.grey,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),// Цвет разделителей
    );

    // Тёмная тема
    final darkTheme = ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xff29293d), // Основной цвет для тёмной темы
      colorScheme: const ColorScheme.dark(
        primary: Color(0xff29293d), // Основной цвет (кнопки, AppBar)
        onPrimary: Colors.white,    // Цвет текста на кнопках и AppBar
        secondary: Color(0xffffffff), // Дополнительный цвет
        onSecondary: Colors.white,    // Цвет текста на дополнительном фоне
        secondaryContainer: Color(0xff656796), // Тёмный фон для градиента
        primaryContainer: Color(0xff29293d), // Фон приложения
        surface: Color(0xff1e1e1e),    // Фон карточек
        onSurface: Colors.white,       // Цвет текста на карточках
        error: Colors.red,             // Цвет для ошибок
        onError: Colors.white,         // Цвет текста на фоне ошибки
      ),
      cardColor: const Color(0xff1e1e1e), // Цвет фона карточек
      dividerColor: Colors.grey,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),// Цвет разделителей
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Правда или Действие',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: settingsProvider.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}