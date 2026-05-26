import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/question.dart';
import '../theme/space_theme.dart';

class QuestionCardWidget extends StatelessWidget {
  final Question question;
  final int questionNumber;

  const QuestionCardWidget({
    super.key,
    required this.question,
    required this.questionNumber,
  });

  Color get _batteryColor {
    switch (question.battery) {
      case BatteryType.verbal:
        return SpaceTheme.cosmicPurple;
      case BatteryType.quantitative:
        return SpaceTheme.cometBlue;
      case BatteryType.nonverbal:
        return SpaceTheme.orangeAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: SpaceTheme.cardGlass,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: SpaceTheme.cardGlassBorder,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: _batteryColor.withOpacity(0.1),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Battery type badge row
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Battery badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _batteryColor.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _batteryColor.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      question.batteryLabel,
                      style: GoogleFonts.nunito(
                        fontSize: 12,
                        color: _batteryColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  // Subtype badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      question.subtypeLabel,
                      style: GoogleFonts.nunito(
                        fontSize: 11,
                        color: SpaceTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Question text
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Text(
                question.questionText,
                style: GoogleFonts.nunito(
                  fontSize: 19,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
