import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../theme/space_theme.dart';
import '../widgets/animated_star_field.dart';
import '../widgets/space_button.dart';

class MissionCompleteScreen extends StatefulWidget {
  const MissionCompleteScreen({super.key});

  @override
  State<MissionCompleteScreen> createState() => _MissionCompleteScreenState();
}

class _MissionCompleteScreenState extends State<MissionCompleteScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _scoreAnimController;
  // Initialized in initState to avoid LateInitializationError
  Animation<double>? _scoreAnim;
  late AnimationController _starsController;
  late Animation<double> _starsAnim;

  int _correctCount = 0;
  int _totalCount = 10;
  bool _argsLoaded = false;

  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 4));

    _scoreAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Default animation (will be updated in didChangeDependencies)
    _scoreAnim = Tween<double>(begin: 0, end: 0).animate(_scoreAnimController);

    _starsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _starsAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _starsController, curve: Curves.elasticOut),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _confettiController.play();
        _scoreAnimController.forward();
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) _starsController.forward();
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_argsLoaded) {
      _loadArguments();
      _argsLoaded = true;
    }
  }

  void _loadArguments() {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _correctCount = args['correctCount'] as int? ?? 0;
      _totalCount = args['totalCount'] as int? ?? 10;
    }
    _scoreAnim = Tween<double>(begin: 0, end: _correctCount.toDouble())
        .animate(
      CurvedAnimation(
          parent: _scoreAnimController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _scoreAnimController.dispose();
    _starsController.dispose();
    super.dispose();
  }

  double get _percentage => _totalCount > 0 ? _correctCount / _totalCount : 0;

  int get _starsEarned {
    if (_percentage >= 1.0) return 3;
    if (_percentage >= 0.7) return 2;
    if (_percentage >= 0.4) return 1;
    return 0;
  }

  String get _badge {
    if (_starsEarned == 3) return 'Galaxy Brain 🧠';
    if (_starsEarned == 2) return 'Star Navigator 🌟';
    if (_starsEarned == 1) return 'Space Cadet 🚀';
    return 'Keep Training! 💪';
  }

  Color get _badgeColor {
    if (_starsEarned == 3) return SpaceTheme.goldenStar;
    if (_starsEarned == 2) return SpaceTheme.cometBlue;
    if (_starsEarned == 1) return SpaceTheme.cosmicPurple;
    return SpaceTheme.textSecondary;
  }

  Color get _scoreColor {
    if (_percentage >= 0.7) return SpaceTheme.alienGreen;
    if (_percentage >= 0.4) return SpaceTheme.goldenStar;
    return SpaceTheme.redAlert;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SpaceTheme.bgDeepStart,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: SpaceTheme.backgroundGradient,
            ),
          ),
          const AnimatedStarField(starCount: 100, shootingStarCount: 5),

          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2, // straight down
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              maxBlastForce: 30,
              minBlastForce: 15,
              gravity: 0.3,
              colors: const [
                SpaceTheme.goldenStar,
                SpaceTheme.cosmicPurple,
                SpaceTheme.cometBlue,
                SpaceTheme.alienGreen,
                Colors.white,
                Color(0xFFFF6B6B),
              ],
              createParticlePath: _drawStar,
            ),
          ),

          // Left confetti
          Align(
            alignment: Alignment.topLeft,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: -pi / 4,
              emissionFrequency: 0.06,
              numberOfParticles: 10,
              maxBlastForce: 40,
              minBlastForce: 20,
              gravity: 0.25,
              colors: const [
                SpaceTheme.goldenStar,
                SpaceTheme.alienGreen,
                Colors.white,
              ],
            ),
          ),

          // Right confetti
          Align(
            alignment: Alignment.topRight,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi + pi / 4,
              emissionFrequency: 0.06,
              numberOfParticles: 10,
              maxBlastForce: 40,
              minBlastForce: 20,
              gravity: 0.25,
              colors: const [
                SpaceTheme.goldenStar,
                SpaceTheme.cosmicPurple,
                SpaceTheme.cometBlue,
              ],
            ),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // Title
                    Text(
                      'Mission Complete! 🎉',
                      style: GoogleFonts.fredokaOne(
                        fontSize: 34,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: SpaceTheme.cosmicPurple,
                            blurRadius: 15,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(begin: const Offset(0.7, 0.7)),

                    const SizedBox(height: 8),

                    // Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: _badgeColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _badgeColor.withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        _badge,
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          color: _badgeColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ).animate().fadeIn(delay: 300.ms),

                    const SizedBox(height: 30),

                    // Score display
                    _buildScoreDisplay(),

                    const SizedBox(height: 24),

                    // Stars earned
                    _buildStarsRow(),

                    const SizedBox(height: 28),

                    // Performance breakdown
                    _buildBreakdownCard(),

                    const SizedBox(height: 32),

                    // Buttons
                    SpaceButton(
                      label: '🔄 Try Again',
                      width: double.infinity,
                      height: 60,
                      fontSize: 18,
                      gradient: LinearGradient(
                        colors: [
                          SpaceTheme.cosmicPurple.withOpacity(0.8),
                          SpaceTheme.cometBlue.withOpacity(0.8),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          '/practice',
                          arguments:
                              (ModalRoute.of(context)?.settings.arguments
                                      as Map<String, dynamic>?)?[
                                  'batteryChoice'],
                        );
                      },
                    ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.3),

                    const SizedBox(height: 14),

                    SpaceButton(
                      label: '🚀 Next Mission',
                      width: double.infinity,
                      height: 60,
                      fontSize: 18,
                      gradient: SpaceTheme.primaryButtonGradient,
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/battery-selection',
                          (route) => route.settings.name == '/home',
                        );
                      },
                    ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.3),

                    const SizedBox(height: 14),

                    TextButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/home',
                        (route) => false,
                      ),
                      child: Text(
                        'Back to Home',
                        style: GoogleFonts.nunito(
                          fontSize: 15,
                          color: SpaceTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: SpaceTheme.textSecondary,
                        ),
                      ),
                    ).animate().fadeIn(delay: 900.ms),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreDisplay() {
    final scoreAnim = _scoreAnim!;
    return AnimatedBuilder(
      animation: scoreAnim,
      builder: (context, child) {
        final animatedScore = scoreAnim.value.round();
        return Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                _scoreColor.withOpacity(0.25),
                _scoreColor.withOpacity(0.05),
              ],
            ),
            border: Border.all(
              color: _scoreColor.withOpacity(0.6),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: _scoreColor.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$animatedScore',
                style: GoogleFonts.fredokaOne(
                  fontSize: 64,
                  color: _scoreColor,
                  height: 1.0,
                ),
              ),
              Container(
                height: 2,
                width: 60,
                color: _scoreColor.withOpacity(0.5),
              ),
              const SizedBox(height: 4),
              Text(
                '$_totalCount',
                style: GoogleFonts.fredokaOne(
                  fontSize: 28,
                  color: _scoreColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
        );
      },
    ).animate().scale(
          delay: 200.ms,
          duration: 600.ms,
          curve: Curves.elasticOut,
          begin: const Offset(0.5, 0.5),
        );
  }

  Widget _buildStarsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final isEarned = i < _starsEarned;
        return AnimatedBuilder(
          animation: _starsAnim,
          builder: (context, child) {
            final delay = i * 0.2;
            final progress =
                (((_starsAnim.value - delay) / 0.6).clamp(0.0, 1.0));
            final scale = isEarned ? progress : 1.0;

            return Transform.scale(
              scale: scale,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  isEarned ? '⭐' : '☆',
                  style: TextStyle(
                    fontSize: 48,
                    color: isEarned
                        ? SpaceTheme.goldenStar
                        : Colors.white.withOpacity(0.2),
                    shadows: isEarned
                        ? [
                            Shadow(
                              color: SpaceTheme.goldenStar.withOpacity(0.6),
                              blurRadius: 10,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildBreakdownCard() {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final batteryChoiceRaw = args?['batteryChoice'];
    String? batteryChoice;
    if (batteryChoiceRaw is String) {
      batteryChoice = batteryChoiceRaw;
    } else if (batteryChoiceRaw is Map) {
      batteryChoice = batteryChoiceRaw['batteryChoice'] as String?;
    }
    batteryChoice ??= 'full';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SpaceTheme.cardGlass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: SpaceTheme.cardGlassBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mission Report',
            style: GoogleFonts.fredokaOne(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 14),
          _buildStatRow('📊 Score', '$_correctCount / $_totalCount correct'),
          const SizedBox(height: 10),
          _buildStatRow(
            '🎯 Accuracy',
            '${(_percentage * 100).round()}%',
          ),
          const SizedBox(height: 10),
          _buildStatRow(
            '⭐ Stars Earned',
            '$_starsEarned / 3',
          ),
          const SizedBox(height: 10),
          _buildStatRow(
            '🏆 Rank',
            _badge,
          ),
          const SizedBox(height: 14),

          // Performance bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Performance',
                style: GoogleFonts.nunito(
                  fontSize: 13,
                  color: SpaceTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AnimatedBuilder(
                  animation: _scoreAnimController,
                  builder: (context, child) {
                    return LinearProgressIndicator(
                      value: _percentage * _scoreAnimController.value,
                      minHeight: 14,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(_scoreColor),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2);
  }

  Widget _buildStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(
            fontSize: 15,
            color: SpaceTheme.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.nunito(
            fontSize: 15,
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Path _drawStar(Size size) {
    final path = Path();
    final double w = size.width;
    final double h = size.height;

    path.moveTo(w * 0.5, 0);
    path.lineTo(w * 0.61, h * 0.35);
    path.lineTo(w, h * 0.35);
    path.lineTo(w * 0.69, h * 0.57);
    path.lineTo(w * 0.79, h);
    path.lineTo(w * 0.5, h * 0.75);
    path.lineTo(w * 0.21, h);
    path.lineTo(w * 0.31, h * 0.57);
    path.lineTo(0, h * 0.35);
    path.lineTo(w * 0.39, h * 0.35);
    path.close();

    return path;
  }
}
