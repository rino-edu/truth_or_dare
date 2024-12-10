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
        title: const Text('Настройки'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text('Тёмная тема'),
            value: settingsProvider.isDarkTheme,
            onChanged: (value) {
              settingsProvider.toggleTheme();
            },
          ),
          SwitchListTile(
            title: const Text('Читать вопросы вслух'),
            value: settingsProvider.isVoiceEnabled,
            onChanged: (value) {
              settingsProvider.toggleVoice();
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Политика конфиденциальности'),
            onTap: () async {
              final policyText = await _loadTextFromFile('assets/texts/policy.txt');
              _showDialog(context, 'Политика конфиденциальности', policyText);
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('О приложении'),
            onTap: () async {
              final appInfoText = await _loadTextFromFile('assets/texts/info.txt');
              _showDialog(context, 'О приложении', appInfoText);
            },
          ),
        ],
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
