enum BatteryType {
  verbal,
  quantitative,
  nonverbal,
}

enum QuestionSubtype {
  numberSeries,
  numberPuzzle,
  sentenceCompletion,
  verbalClassification,
  figureClassification,
}

class Question {
  final int id;
  final BatteryType battery;
  final QuestionSubtype subtype;
  final String questionText;
  final List<String> options;
  final int correctIndex; // 0-based index
  final String explanation;
  final String? hintText;

  const Question({
    required this.id,
    required this.battery,
    required this.subtype,
    required this.questionText,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.hintText,
  });

  String get correctAnswer => options[correctIndex];

  String get batteryLabel {
    switch (battery) {
      case BatteryType.verbal:
        return '📖 WORD POWER';
      case BatteryType.quantitative:
        return '🔢 NUMBER NINJA';
      case BatteryType.nonverbal:
        return '🔷 SHAPE MASTER';
    }
  }

  String get subtypeLabel {
    switch (subtype) {
      case QuestionSubtype.numberSeries:
        return 'Number Series';
      case QuestionSubtype.numberPuzzle:
        return 'Number Puzzle';
      case QuestionSubtype.sentenceCompletion:
        return 'Sentence Completion';
      case QuestionSubtype.verbalClassification:
        return 'Verbal Classification';
      case QuestionSubtype.figureClassification:
        return 'Figure Classification';
    }
  }
}
