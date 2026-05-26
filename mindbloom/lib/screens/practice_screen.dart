import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/space_theme.dart';
import '../models/question.dart';
import '../data/questions_data.dart';
import '../widgets/animated_star_field.dart';
import '../widgets/question_card_widget.dart';
import '../widgets/answer_button_widget.dart';
import '../widgets/progress_stars_widget.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen>
    with TickerProviderStateMixin {
  List<Question> _questions = [];
  bool _questionsLoaded = false;
  int _currentIndex = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _correctCount = 0;
  bool _hintUsed = false;
  bool _showHintText = false;

  late AnimationController _feedbackController;
  late Animation<double> _feedbackSlide;
  late AnimationController _particleController;

  // Per-question tracking for summary
  final List<bool?> _answerResults = [];

  @override
  void initState() {
    super.initState();

    _feedbackController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _feedbackSlide = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _feedbackController, curve: Curves.easeOutCubic),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_questionsLoaded) {
      _loadQuestions();
      _questionsLoaded = true;
    }
  }

  void _loadQuestions() {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final batteryChoice = args?['batteryChoice'] as String? ?? 'full';
    var qs = QuestionsData.getQuestionsByBatteryChoice(batteryChoice);
    if (qs.length > 10) {
      qs = qs.sublist(0, 10);
    }
    setState(() {
      _questions = qs;
      _answerResults.clear();
      for (int i = 0; i < _questions.length; i++) {
        _answerResults.add(null);
      }
    });
  }

  Question get currentQuestion => _questions[_currentIndex];

  void _onAnswerSelected(int index) {
    if (_isAnswered || _questions.isEmpty) return;

    final isCorrect = index == currentQuestion.correctIndex;

    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      _showHintText = false;
      if (isCorrect) {
        _correctCount++;
        _answerResults[_currentIndex] = true;
      } else {
        _answerResults[_currentIndex] = false;
      }
    });

    _feedbackController.forward(from: 0);
    if (isCorrect) {
      _particleController.forward(from: 0);
    }

    final delay = isCorrect
        ? const Duration(milliseconds: 1800)
        : const Duration(milliseconds: 2400);

    Future.delayed(delay, () {
      if (!mounted) return;
      _feedbackController.reverse().then((_) {
        if (!mounted) return;
        _advanceQuestion();
      });
    });
  }

  void _advanceQuestion() {
    if (_currentIndex >= _questions.length - 1) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      Navigator.pushReplacementNamed(
        context,
        '/mission-complete',
        arguments: {
          'correctCount': _correctCount,
          'totalCount': _questions.length,
          'answerResults': List<bool?>.from(_answerResults),
          'batteryChoice': args?['batteryChoice'] ?? 'full',
        },
      );
    } else {
      setState(() {
        _currentIndex++;
        _selectedAnswerIndex = null;
        _isAnswered = false;
        _hintUsed = false;
        _showHintText = false;
      });
    }
  }

  void _onHintTap() {
    if (_hintUsed || _isAnswered) return;
    setState(() {
      _hintUsed = true;
      _showHintText = true;
    });
  }

  AnswerButtonState _getButtonState(int index) {
    if (!_isAnswered) return AnswerButtonState.normal;
    if (index == _selectedAnswerIndex) {
      return index == currentQuestion.correctIndex
          ? AnswerButtonState.selectedCorrect
          : AnswerButtonState.selectedWrong;
    }
    if (index == currentQuestion.correctIndex) {
      return AnswerButtonState.revealedCorrect;
    }
    return AnswerButtonState.normal;
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: SpaceTheme.bgDeepStart,
        body: Container(
          decoration: const BoxDecoration(
            gradient: SpaceTheme.backgroundGradient,
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: SpaceTheme.cosmicPurple,
            ),
          ),
        ),
      );
    }

    final isCorrectAnswer = _isAnswered &&
        _selectedAnswerIndex == currentQuestion.correctIndex;

    return Scaffold(
      backgroundColor: SpaceTheme.bgDeepStart,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: SpaceTheme.backgroundGradient,
            ),
          ),
          const AnimatedStarField(starCount: 60, subtle: true),

          SafeArea(
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _showExitDialog,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: SpaceTheme.cardGlass,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: SpaceTheme.cardGlassBorder,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const Spacer(),
                      ProgressStarsWidget(
                        totalQuestions: _questions.length,
                        currentQuestion: _currentIndex + 1,
                        correctCount: _correctCount,
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _onHintTap,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _hintUsed
                                ? SpaceTheme.cardGlass
                                : SpaceTheme.goldenStar.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _hintUsed
                                  ? Colors.white.withOpacity(0.1)
                                  : SpaceTheme.goldenStar.withOpacity(0.5),
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '💡',
                              style: TextStyle(
                                fontSize: 18,
                                color: _hintUsed
                                    ? Colors.white.withOpacity(0.3)
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        QuestionCardWidget(
                          question: currentQuestion,
                          questionNumber: _currentIndex + 1,
                        )
                            .animate(key: ValueKey('q_$_currentIndex'))
                            .fadeIn(duration: 300.ms)
                            .slideY(begin: -0.1, end: 0),

                        if (_showHintText &&
                            currentQuestion.hintText != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: SpaceTheme.goldenStar.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: SpaceTheme.goldenStar.withOpacity(0.35),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Text('💡', style: TextStyle(fontSize: 18)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    currentQuestion.hintText!,
                                    style: GoogleFonts.nunito(
                                      fontSize: 14,
                                      color: SpaceTheme.goldenStar,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ).animate().fadeIn(duration: 300.ms),
                        ],

                        const SizedBox(height: 20),

                        _buildAnswerGrid(),

                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Feedback bottom sheet
          if (_isAnswered)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _feedbackSlide,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, 220 * _feedbackSlide.value),
                    child: child,
                  );
                },
                child: _buildFeedbackSheet(isCorrectAnswer),
              ),
            ),

          // Particle effect
          if (_isAnswered && isCorrectAnswer)
            IgnorePointer(
              child: AnimatedBuilder(
                animation: _particleController,
                builder: (context, child) {
                  return CustomPaint(
                    painter: _ParticlePainter(
                        progress: _particleController.value),
                    size: Size.infinite,
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnswerGrid() {
    const labels = ['A', 'B', 'C', 'D'];
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 6),
                child: AnswerButtonWidget(
                  letter: labels[0],
                  answerText: currentQuestion.options[0],
                  buttonState: _getButtonState(0),
                  isEnabled: !_isAnswered,
                  onTap: () => _onAnswerSelected(0),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 6),
                child: AnswerButtonWidget(
                  letter: labels[1],
                  answerText: currentQuestion.options[1],
                  buttonState: _getButtonState(1),
                  isEnabled: !_isAnswered,
                  onTap: () => _onAnswerSelected(1),
                ),
              ),
            ),
          ],
        ).animate(key: ValueKey('grid1_$_currentIndex'))
            .fadeIn(delay: 200.ms, duration: 300.ms),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 6),
                child: AnswerButtonWidget(
                  letter: labels[2],
                  answerText: currentQuestion.options[2],
                  buttonState: _getButtonState(2),
                  isEnabled: !_isAnswered,
                  onTap: () => _onAnswerSelected(2),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 6),
                child: AnswerButtonWidget(
                  letter: labels[3],
                  answerText: currentQuestion.options[3],
                  buttonState: _getButtonState(3),
                  isEnabled: !_isAnswered,
                  onTap: () => _onAnswerSelected(3),
                ),
              ),
            ),
          ],
        ).animate(key: ValueKey('grid2_$_currentIndex'))
            .fadeIn(delay: 300.ms, duration: 300.ms),
      ],
    );
  }

  Widget _buildFeedbackSheet(bool isCorrect) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isCorrect
            ? SpaceTheme.alienGreen.withOpacity(0.15)
            : SpaceTheme.redAlert.withOpacity(0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isCorrect
              ? SpaceTheme.alienGreen.withOpacity(0.5)
              : SpaceTheme.redAlert.withOpacity(0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isCorrect
                ? SpaceTheme.alienGreen.withOpacity(0.2)
                : SpaceTheme.redAlert.withOpacity(0.15),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                isCorrect ? '🌟 Correct!' : '❌ Not quite!',
                style: GoogleFonts.fredokaOne(
                  fontSize: 22,
                  color: isCorrect
                      ? SpaceTheme.alienGreen
                      : const Color(0xFFFF7043),
                ),
              ),
              const Spacer(),
              if (isCorrect) const Text('🎉', style: TextStyle(fontSize: 22)),
            ],
          ),
          const SizedBox(height: 8),
          if (!isCorrect) ...[
            Text(
              'The answer is: ${currentQuestion.correctAnswer}',
              style: GoogleFonts.nunito(
                fontSize: 15,
                color: const Color(0xFFFF8A65),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
          ],
          Text(
            currentQuestion.explanation,
            style: GoogleFonts.nunito(
              fontSize: 15,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1464),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: SpaceTheme.cosmicPurple.withOpacity(0.5),
            width: 1,
          ),
        ),
        title: Text(
          'Leave Mission?',
          style: GoogleFonts.fredokaOne(color: Colors.white, fontSize: 22),
        ),
        content: Text(
          'Your progress will be lost. Are you sure?',
          style: GoogleFonts.nunito(color: SpaceTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Stay',
              style: GoogleFonts.nunito(
                color: SpaceTheme.cometBlue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(
              'Leave',
              style: GoogleFonts.nunito(
                color: SpaceTheme.redAlert,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Particle painter for correct-answer celebration ─────────────────────────

class _ParticleData {
  final double angle;
  final double speed;
  final double size;
  final Color color;

  const _ParticleData({
    required this.angle,
    required this.speed,
    required this.size,
    required this.color,
  });
}

class _ParticlePainter extends CustomPainter {
  final double progress;

  static final List<_ParticleData> _particles = _generateParticles();

  static List<_ParticleData> _generateParticles() {
    final colors = [
      SpaceTheme.goldenStar,
      SpaceTheme.alienGreen,
      SpaceTheme.cosmicPurple,
      SpaceTheme.cometBlue,
      Colors.white,
      const Color(0xFFFF6B6B),
    ];
    return List.generate(24, (i) {
      return _ParticleData(
        angle: (i / 24) * 2 * pi,
        speed: 120.0 + (i % 4) * 50.0,
        size: 3.0 + (i % 3).toDouble(),
        color: colors[i % colors.length],
      );
    });
  }

  const _ParticlePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;

    final cx = size.width / 2;
    final cy = size.height * 0.35;

    for (final p in _particles) {
      final t = progress;
      final dx = cos(p.angle) * p.speed * t;
      final dy = sin(p.angle) * p.speed * t - 60 * t;
      final opacity = (1.0 - t).clamp(0.0, 1.0);
      final radius = (p.size * (1.0 - t * 0.5)).clamp(0.5, 5.0);

      canvas.drawCircle(
        Offset(cx + dx, cy + dy),
        radius,
        Paint()..color = p.color.withOpacity(opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.progress != progress;
}
