import '../models/question.dart';

class QuestionsData {
  static const List<Question> allQuestions = [
    // ─── NUMBER SERIES ───────────────────────────────────────────────────────
    Question(
      id: 1,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberSeries,
      questionText: 'What comes next?\n\n2,  4,  6,  8,  ___',
      options: ['9', '10', '11', '12'],
      correctIndex: 1,
      explanation: 'Add 2 each time! 8 + 2 = 10 🚀',
      hintText: 'Look at the difference between each pair of numbers.',
    ),
    Question(
      id: 2,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberSeries,
      questionText: 'What comes next?\n\n3,  6,  12,  24,  ___',
      options: ['36', '42', '48', '30'],
      correctIndex: 2,
      explanation: 'Double each number! 24 × 2 = 48 ⭐',
      hintText: 'Try multiplying each number to get the next one.',
    ),
    Question(
      id: 3,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberSeries,
      questionText: 'What comes next?\n\n1,  4,  9,  16,  ___',
      options: ['20', '25', '24', '22'],
      correctIndex: 1,
      explanation: 'These are 1², 2², 3², 4²... next is 5² = 25! 🧠',
      hintText: 'Try squaring 1, 2, 3, 4... what\'s the pattern?',
    ),
    Question(
      id: 4,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberSeries,
      questionText: 'What comes next?\n\n20,  17,  14,  11,  ___',
      options: ['7', '8', '9', '10'],
      correctIndex: 1,
      explanation: 'Subtract 3 each time! 11 - 3 = 8 🌙',
      hintText: 'Is the sequence going up or down?',
    ),

    // ─── NUMBER PUZZLES ───────────────────────────────────────────────────────
    Question(
      id: 5,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberPuzzle,
      questionText: 'Find the missing number!\n\n5 + ___ = 3 + 9',
      options: ['7', '6', '8', '5'],
      correctIndex: 0,
      explanation: '3 + 9 = 12, so 5 + ___ = 12, that means ___ = 7! 🔢',
      hintText: 'First solve the right side, then find the missing number.',
    ),
    Question(
      id: 6,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberPuzzle,
      questionText: 'Find the missing number!\n\n4 × ___ = 24 ÷ 2',
      options: ['3', '4', '5', '6'],
      correctIndex: 0,
      explanation: '24 ÷ 2 = 12, so 4 × ___ = 12, that means ___ = 3! 💡',
      hintText: 'Start by solving the division on the right side.',
    ),
    Question(
      id: 7,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberPuzzle,
      questionText: 'Find the missing number!\n\n15 - ___ = 4 + 4',
      options: ['6', '7', '8', '9'],
      correctIndex: 1,
      explanation: '4 + 4 = 8, so 15 - ___ = 8, that means ___ = 7! ✨',
      hintText: 'Solve the addition on the right first.',
    ),
    Question(
      id: 8,
      battery: BatteryType.quantitative,
      subtype: QuestionSubtype.numberPuzzle,
      questionText: 'Find the missing number!\n\n2 × 6 = ___ + 7',
      options: ['4', '5', '6', '7'],
      correctIndex: 1,
      explanation: '2 × 6 = 12, so ___ + 7 = 12, that means ___ = 5! 🌟',
      hintText: 'Solve the multiplication on the left first.',
    ),

    // ─── SENTENCE COMPLETION ──────────────────────────────────────────────────
    Question(
      id: 9,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.sentenceCompletion,
      questionText: 'Choose the best word:\n\n"The brave astronaut was ___ to explore the new planet."',
      options: ['afraid', 'excited', 'bored', 'sleeping'],
      correctIndex: 1,
      explanation: 'Brave people feel EXCITED to explore, not afraid! 🚀',
      hintText: 'What does "brave" tell you about how the person feels?',
    ),
    Question(
      id: 10,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.sentenceCompletion,
      questionText: 'Choose the best word:\n\n"She studied ___ every night, so she aced the test."',
      options: ['never', 'lazily', 'hard', 'once'],
      correctIndex: 2,
      explanation: 'Studying HARD leads to acing tests! 📚',
      hintText: 'What kind of studying helps you do well on a test?',
    ),
    Question(
      id: 11,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.sentenceCompletion,
      questionText: 'Choose the best word:\n\n"The puppy was so ___ that it wagged its tail all day."',
      options: ['sad', 'hungry', 'happy', 'tired'],
      correctIndex: 2,
      explanation: 'Tail wagging means the puppy is HAPPY! 🐶',
      hintText: 'Why do puppies wag their tails?',
    ),
    Question(
      id: 12,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.sentenceCompletion,
      questionText: 'Choose the best word:\n\n"Unlike the noisy city, the forest was very ___."',
      options: ['loud', 'crowded', 'quiet', 'busy'],
      correctIndex: 2,
      explanation: '"Unlike" tells us it\'s the opposite — the forest is QUIET! 🌲',
      hintText: 'The word "unlike" is a big clue — it means opposite!',
    ),

    // ─── VERBAL CLASSIFICATION ────────────────────────────────────────────────
    Question(
      id: 13,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.verbalClassification,
      questionText: 'Which word belongs in the same group?\n\nMercury,  Venus,  Earth  →  ___',
      options: ['Sun', 'Moon', 'Mars', 'Star'],
      correctIndex: 2,
      explanation: 'They\'re all planets in our solar system! Mars is also a planet 🪐',
      hintText: 'What are Mercury, Venus, and Earth? What group do they belong to?',
    ),
    Question(
      id: 14,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.verbalClassification,
      questionText: 'Which word belongs in the same group?\n\nRose,  Tulip,  Daisy  →  ___',
      options: ['Oak', 'Sunflower', 'Grass', 'Cactus'],
      correctIndex: 1,
      explanation: 'They\'re all flowers! Sunflower is also a flower 🌸',
      hintText: 'What kind of plants are Rose, Tulip, and Daisy?',
    ),
    Question(
      id: 15,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.verbalClassification,
      questionText: 'Which word belongs in the same group?\n\nPiano,  Guitar,  Violin  →  ___',
      options: ['Drum', 'Trumpet', 'Flute', 'All of these'],
      correctIndex: 3,
      explanation: 'They\'re all musical instruments — so are Drum, Trumpet, and Flute! 🎵',
      hintText: 'What do Piano, Guitar, and Violin have in common?',
    ),
    Question(
      id: 16,
      battery: BatteryType.verbal,
      subtype: QuestionSubtype.verbalClassification,
      questionText: 'Which word belongs in the same group?\n\nSquare,  Triangle,  Circle  →  ___',
      options: ['Line', 'Color', 'Rectangle', 'Big'],
      correctIndex: 2,
      explanation: 'They\'re all 2D shapes! Rectangle is also a shape 🔷',
      hintText: 'What kind of thing are Square, Triangle, and Circle?',
    ),

    // ─── FIGURE CLASSIFICATION ────────────────────────────────────────────────
    Question(
      id: 17,
      battery: BatteryType.nonverbal,
      subtype: QuestionSubtype.figureClassification,
      questionText: 'Which symbol belongs with these?\n\n⬛  🟥  🟦  →  ___',
      options: ['⬜', '🟨', '▷', '○'],
      correctIndex: 1,
      explanation: 'They\'re all FILLED/COLORED shapes! Yellow square is filled too 🎨',
      hintText: 'Look closely — are the shapes filled in or empty?',
    ),
    Question(
      id: 18,
      battery: BatteryType.nonverbal,
      subtype: QuestionSubtype.figureClassification,
      questionText: 'Which symbol belongs with these?\n\n🔺  🔻  ▲  →  ___',
      options: ['⬛', '🔷', '△', '●'],
      correctIndex: 2,
      explanation: 'They\'re all triangles! △ is also a triangle 🔺',
      hintText: 'How many sides do each of the symbols have?',
    ),
    Question(
      id: 19,
      battery: BatteryType.nonverbal,
      subtype: QuestionSubtype.figureClassification,
      questionText: 'Which symbol belongs with these?\n\n🌟  ⭐  💫  →  ___',
      options: ['☀️', '🌙', '✨', '🌈'],
      correctIndex: 2,
      explanation: 'They\'re all sparkles/stars! ✨ fits the star family ⭐',
      hintText: 'What shape do all three symbols share?',
    ),
    Question(
      id: 20,
      battery: BatteryType.nonverbal,
      subtype: QuestionSubtype.figureClassification,
      questionText: 'Which symbol belongs with these?\n\n🔴  🟠  🟡  →  ___',
      options: ['🔵', '🟢', '🟤', '🔶'],
      correctIndex: 2,
      explanation: 'Red, Orange, Yellow are WARM colors! Brown is also a warm color 🎨',
      hintText: 'Think about which colors are "warm" and which are "cool".',
    ),
  ];

  static List<Question> getByBattery(BatteryType battery) {
    return allQuestions.where((q) => q.battery == battery).toList();
  }

  static List<Question> getMixedQuestions({int count = 10}) {
    final shuffled = List<Question>.from(allQuestions)..shuffle();
    return shuffled.take(count).toList();
  }

  static List<Question> getQuestionsByBatteryChoice(String batteryChoice) {
    switch (batteryChoice) {
      case 'verbal':
        return getByBattery(BatteryType.verbal);
      case 'quantitative':
        return getByBattery(BatteryType.quantitative);
      case 'nonverbal':
        return getByBattery(BatteryType.nonverbal);
      case 'full':
      default:
        return getMixedQuestions(count: 10);
    }
  }
}
