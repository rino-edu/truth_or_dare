import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../models/player.dart';
import '../models/question.dart';

class GameProvider extends ChangeNotifier {
  final List<Player> _players = [];
  int _currentPlayerIndex = 0;

  final List<Question> _questions = [
    Question(text: "Если бы ты мог изменить одно событие из своей жизни, что бы это было?", isTruth: true),
    Question(text: "Сделай 10 прыжков на одной ноге.", isTruth: false),
    Question(text: "Кого из игроков ты считаешь самым смешным?", isTruth: true),
    Question(text: "Станцуй как робот в течение 30 секунд.", isTruth: false),
  ];

  List<Question> get allQuestions => List.unmodifiable(_questions);

  // Добавление пользовательского вопроса
  Future<void> addCustomQuestion(String text, bool isTruth) async {
    final newQuestion = Question(text: text, isTruth: isTruth, isCustom: true);
    _questions.add(newQuestion);
    notifyListeners();
    await _saveCustomQuestions(); // Сохраняем в локальное хранилище
  }

  // Сохранение пользовательских вопросов в shared_preferences
  Future<void> _saveCustomQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final customQuestions = _questions
        .where((q) => q.isCustom)
        .map((q) => jsonEncode(q.toMap()))
        .toList();
    await prefs.setStringList('custom_questions', customQuestions);
  }

  // Загрузка пользовательских вопросов из shared_preferences
  Future<void> loadCustomQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final customQuestions = prefs.getStringList('custom_questions') ?? [];
    _questions.addAll(
      customQuestions.map((q) => Question.fromMap(jsonDecode(q))),
    );
    notifyListeners();
  }

  // Редактировать вопрос
  void updateQuestion(int index, String newText, bool isTruth) {
    final updatedQuestion = Question(
      text: newText,
      isTruth: isTruth,
      isCustom: _questions[index].isCustom,
    );
    _questions[index] = updatedQuestion;
    notifyListeners();
    _saveCustomQuestions(); // Сохранение изменений
  }

// Удалить вопрос
  void deleteQuestion(int index) {
    _questions.removeAt(index);
    notifyListeners();
    _saveCustomQuestions(); // Сохранение изменений
  }

  void addPlayer(String name) {
    _players.add(Player(name: name));
    notifyListeners();
  }

  String get currentPlayerName => _players.isNotEmpty
      ? _players[_currentPlayerIndex].name
      : "Нет игроков";

  Question getRandomQuestion(bool isTruth) {
    final filteredQuestions =
    _questions.where((q) => q.isTruth == isTruth).toList();
    return filteredQuestions[Random().nextInt(filteredQuestions.length)];
  }

  void nextPlayer() {
    _currentPlayerIndex = (_currentPlayerIndex + 1) % _players.length;
    notifyListeners();
  }

  List<Player> get players => _players;

  void resetGame() {
    _players.clear();
    _currentPlayerIndex = 0;
    notifyListeners();
  }
}
