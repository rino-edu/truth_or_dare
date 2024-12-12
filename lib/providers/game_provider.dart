import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../models/player.dart';
import '../models/question.dart';

class GameProvider extends ChangeNotifier {
  final List<Player> _players = [];
  int _currentPlayerIndex = 0;

  final List<Question> _questions = [];

  List<Question> get allQuestions => List.unmodifiable(_questions);

  GameProvider() {
    _loadInitialQuestions(); // Загрузка вопросов при инициализации
  }

  Future<void> _loadInitialQuestions() async {
    // Загрузка базовых вопросов из JSON-файлов
    final truthQuestions = await _loadQuestionsFromJson('assets/questions/truth_questions.json', true);
    final dareQuestions = await _loadQuestionsFromJson('assets/questions/dare_questions.json', false);
    _questions.addAll([...truthQuestions, ...dareQuestions]);

    // Загрузка пользовательских вопросов из shared_preferences
    await _loadCustomQuestions();
    notifyListeners();
  }

  Future<List<Question>> _loadQuestionsFromJson(String path, bool isTruth) async {
    try {
      final jsonString = await rootBundle.loadString(path);
      final List<dynamic> jsonData = jsonDecode(jsonString);
      return jsonData.map((text) => Question(text: text, isTruth: isTruth)).toList();
    } catch (e) {
      return [];
    }
  }

  // Добавление пользовательского вопроса
  Future<void> addCustomQuestion(String text, bool isTruth) async {
    final newQuestion = Question(text: text, isTruth: isTruth, isCustom: true);
    _questions.add(newQuestion);
    notifyListeners();
    await _saveCustomQuestions();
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
  Future<void> _loadCustomQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final customQuestions = prefs.getStringList('custom_questions') ?? [];
    _questions.addAll(
      customQuestions.map((q) => Question.fromMap(jsonDecode(q))),
    );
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
    _saveCustomQuestions();
  }

  // Удалить вопрос
  void deleteQuestion(int index) {
    _questions.removeAt(index);
    notifyListeners();
    _saveCustomQuestions();
  }

  void addPlayer(String name) {
    _players.add(Player(name: name));
    notifyListeners();
  }

  void removePlayer(int index) {
    _players.removeAt(index);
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