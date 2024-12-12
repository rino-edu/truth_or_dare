import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Настройки',
          style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w500
          ),
        ),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xff6063fa),
      ),
      body: Container(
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
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            SwitchListTile(
              title: const Text(
                'Тёмная тема',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500
                ),
              ),
              value: settingsProvider.isDarkTheme,
              onChanged: (value) {
                settingsProvider.toggleTheme();
              },
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text(
                'Читать вопросы вслух',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500
                ),
              ),
              value: settingsProvider.isVoiceEnabled,
              onChanged: (value) {
                settingsProvider.toggleVoice();
              },
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(
                Icons.privacy_tip,
                color: Colors.white,
                size: 22,
              ),
              title: const Text(
                'Политика конфиденциальности',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500
                ),
              ),
              onTap: () async {
                final policyText = await _loadTextFromFile('assets/texts/policy.txt');
                _showDialog(context, 'Политика конфиденциальности', policyText);
              },
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(
                Icons.info,
                color: Colors.white,
                size: 22,
              ),
              title: const Text(
                'О приложении',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500
                ),
              ),
              onTap: () async {
                final appInfoText = await _loadTextFromFile('assets/texts/info.txt');
                _showDialog(context, 'О приложении', appInfoText);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<String> _loadTextFromFile(String path) async {
    try {
      return await rootBundle.loadString(path);
    } catch (e) {
      return 'Не удалось загрузить текст.';
    }
  }

  void _showDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('Закрыть'),
            ),
          ],
        );
      },
    );
  }
}
