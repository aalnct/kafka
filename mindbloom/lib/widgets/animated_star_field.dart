import 'dart:math';
import 'package:flutter/material.dart';

class StarData {
  final double x;
  final double y;
  final double size;
  final double twinkleOffset; // phase offset for twinkling

  const StarData({
    required this.x,
    required this.y,
    required this.size,
    required this.twinkleOffset,
  });
}

class ShootingStarData {
  final double startX;
  final double startY;
  final double angle;
  final double speed; // 0.0-1.0 normalized timing
  final double length;

  const ShootingStarData({
    required this.startX,
    required this.startY,
    required this.angle,
    required this.speed,
    required this.length,
  });
}

class AnimatedStarField extends StatefulWidget {
  final int starCount;
  final int shootingStarCount;
  final bool subtle;

  const AnimatedStarField({
    super.key,
    this.starCount = 90,
    this.shootingStarCount = 3,
    this.subtle = false,
  });

  @override
  State<AnimatedStarField> createState() => _AnimatedStarFieldState();
}

class _AnimatedStarFieldState extends State<AnimatedStarField>
    with TickerProviderStateMixin {
  late AnimationController _twinkleController;
  late AnimationController _shootingController;
  late List<StarData> _stars;
  late List<ShootingStarData> _shootingStars;

  @override
  void initState() {
    super.initState();

    final rng = Random(42);

    _stars = List.generate(widget.starCount, (i) {
      return StarData(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: rng.nextDouble() * 2.5 + 0.8,
        twinkleOffset: rng.nextDouble() * 2 * pi,
      );
    });

    _shootingStars = List.generate(widget.shootingStarCount, (i) {
      return ShootingStarData(
        startX: rng.nextDouble() * 0.6 + 0.1,
        startY: rng.nextDouble() * 0.3,
        angle: pi / 6 + rng.nextDouble() * pi / 6,
        speed: i / widget.shootingStarCount,
        length: rng.nextDouble() * 60 + 60,
      );
    });

    _twinkleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _shootingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _twinkleController.dispose();
    _shootingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_twinkleController, _shootingController]),
      builder: (context, child) {
        return CustomPaint(
          painter: _StarFieldPainter(
            stars: _stars,
            shootingStars: _shootingStars,
            twinkleValue: _twinkleController.value,
            shootingValue: _shootingController.value,
            subtle: widget.subtle,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _StarFieldPainter extends CustomPainter {
  final List<StarData> stars;
  final List<ShootingStarData> shootingStars;
  final double twinkleValue;
  final double shootingValue;
  final bool subtle;

  _StarFieldPainter({
    required this.stars,
    required this.shootingStars,
    required this.twinkleValue,
    required this.shootingValue,
    required this.subtle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw twinkling stars
    for (final star in stars) {
      final opacity = (sin(twinkleValue * 2 * pi + star.twinkleOffset) + 1) / 2;
      final baseOpacity = subtle ? 0.25 : 0.55;
      final minOpacity = subtle ? 0.05 : 0.15;
      final finalOpacity = minOpacity + opacity * baseOpacity;

      final paint = Paint()
        ..color = Colors.white.withOpacity(finalOpacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        star.size,
        paint,
      );
    }

    // Draw shooting stars
    for (final shootingStar in shootingStars) {
      // Each shooting star fires at its own time offset in the animation cycle
      final adjustedValue = (shootingValue + shootingStar.speed) % 1.0;
      // Only visible for the first 20% of its cycle
      if (adjustedValue < 0.2) {
        final progress = adjustedValue / 0.2;
        final headOpacity = (1.0 - progress).clamp(0.0, 1.0);

        final startX = shootingStar.startX * size.width;
        final startY = shootingStar.startY * size.height;
        final travel = progress * shootingStar.length * 2;
        final dx = cos(shootingStar.angle) * travel;
        final dy = sin(shootingStar.angle) * travel;

        final headX = startX + dx;
        final headY = startY + dy;
        final tailX = headX - cos(shootingStar.angle) * shootingStar.length;
        final tailY = headY - sin(shootingStar.angle) * shootingStar.length;

        final paint = Paint()
          ..shader = LinearGradient(
            colors: [
              Colors.white.withOpacity(headOpacity),
              Colors.white.withOpacity(0),
            ],
          ).createShader(
            Rect.fromPoints(
              Offset(headX, headY),
              Offset(tailX, tailY),
            ),
          )
          ..strokeWidth = 2.0
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;

        canvas.drawLine(
          Offset(headX, headY),
          Offset(tailX, tailY),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_StarFieldPainter oldDelegate) =>
      oldDelegate.twinkleValue != twinkleValue ||
      oldDelegate.shootingValue != shootingValue;
}
