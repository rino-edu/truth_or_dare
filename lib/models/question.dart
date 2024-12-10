class Question {
  final String text;
  final bool isTruth;
  final bool isCustom; // Поле для пользовательских вопросов

  Question({
    required this.text,
    required this.isTruth,
    this.isCustom = false,
  });

  // Преобразование в Map для хранения
  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'isTruth': isTruth,
      'isCustom': isCustom,
    };
  }

  // Преобразование из Map
  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      text: map['text'],
      isTruth: map['isTruth'],
      isCustom: map['isCustom'] ?? false,
    );
  }
}