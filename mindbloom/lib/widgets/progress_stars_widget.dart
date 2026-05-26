import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/space_theme.dart';

class ProgressStarsWidget extends StatelessWidget {
  final int totalQuestions;
  final int currentQuestion; // 1-based index (current question being shown)
  final int correctCount;

  const ProgressStarsWidget({
    super.key,
    required this.totalQuestions,
    required this.currentQuestion,
    required this.correctCount,
  });

  @override
  Widget build(BuildContext context) {
    // Show one star per answered question, filled if correct
    final answeredCount = currentQuestion - 1;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Stars progress
        ...List.generate(totalQuestions, (i) {
          final isAnswered = i < answeredCount;
          final isCorrect = i < correctCount; // simplified; track per-question
          // Actually we just show answered vs not, and correct vs wrong
          // For this simplified version: first `correctCount` answered are correct
          // This is a prototype so we show filled stars for answered questions
          final isFilled = isAnswered;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              isFilled ? '⭐' : '☆',
              style: TextStyle(
                fontSize: 18,
                color: isFilled
                    ? SpaceTheme.goldenStar
                    : Colors.white.withOpacity(0.3),
              ),
            ).animate(
              onPlay: (controller) {
                if (isFilled) controller.forward(from: 0);
              },
            ).scale(
              duration: 300.ms,
              curve: Curves.elasticOut,
              begin: const Offset(0.5, 0.5),
              end: const Offset(1.0, 1.0),
            ),
          );
        }),

        const SizedBox(width: 12),

        // Question counter
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Text(
            '$currentQuestion/$totalQuestions',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
