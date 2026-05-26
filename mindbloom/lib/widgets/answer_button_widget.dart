import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/space_theme.dart';

enum AnswerButtonState {
  normal,
  selectedCorrect,
  selectedWrong,
  revealedCorrect,
}

class AnswerButtonWidget extends StatefulWidget {
  final String letter; // A, B, C, D
  final String answerText;
  final AnswerButtonState buttonState;
  final VoidCallback? onTap;
  final bool isEnabled;

  const AnswerButtonWidget({
    super.key,
    required this.letter,
    required this.answerText,
    required this.buttonState,
    this.onTap,
    this.isEnabled = true,
  });

  @override
  State<AnswerButtonWidget> createState() => _AnswerButtonWidgetState();
}

class _AnswerButtonWidgetState extends State<AnswerButtonWidget>
    with TickerProviderStateMixin {
  late AnimationController _tapScaleController;
  late AnimationController _shakeController;
  late AnimationController _glowController;
  late Animation<double> _tapScaleAnim;
  late Animation<double> _shakeAnim;
  late Animation<double> _glowAnim;

  @override
  void initState() {
    super.initState();

    _tapScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _tapScaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.95), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.07), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.07, end: 1.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _tapScaleController, curve: Curves.easeInOut),
    );

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _shakeAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -8.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -8.0, end: 8.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8.0, end: -6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -6.0, end: 6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 6.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _glowAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(AnswerButtonWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.buttonState != oldWidget.buttonState) {
      if (widget.buttonState == AnswerButtonState.selectedWrong) {
        _shakeController.forward(from: 0);
        _glowController.forward(from: 0);
      } else if (widget.buttonState == AnswerButtonState.selectedCorrect) {
        _glowController.repeat(reverse: true);
      } else if (widget.buttonState == AnswerButtonState.revealedCorrect) {
        _glowController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _tapScaleController.dispose();
    _shakeController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!widget.isEnabled) return;
    _tapScaleController.forward(from: 0);
    widget.onTap?.call();
  }

  Color get _borderColor {
    switch (widget.buttonState) {
      case AnswerButtonState.selectedCorrect:
        return SpaceTheme.alienGreen;
      case AnswerButtonState.selectedWrong:
        return SpaceTheme.redAlert;
      case AnswerButtonState.revealedCorrect:
        return SpaceTheme.alienGreen;
      case AnswerButtonState.normal:
        return SpaceTheme.cosmicPurple;
    }
  }

  Color get _bgColor {
    switch (widget.buttonState) {
      case AnswerButtonState.selectedCorrect:
        return SpaceTheme.alienGreen.withOpacity(0.25);
      case AnswerButtonState.selectedWrong:
        return SpaceTheme.redAlert.withOpacity(0.2);
      case AnswerButtonState.revealedCorrect:
        return SpaceTheme.alienGreen.withOpacity(0.15);
      case AnswerButtonState.normal:
        return SpaceTheme.cardGlass;
    }
  }

  Color get _letterBgColor {
    switch (widget.buttonState) {
      case AnswerButtonState.selectedCorrect:
        return SpaceTheme.alienGreen;
      case AnswerButtonState.selectedWrong:
        return SpaceTheme.redAlert;
      case AnswerButtonState.revealedCorrect:
        return SpaceTheme.alienGreen;
      case AnswerButtonState.normal:
        return SpaceTheme.cosmicPurple.withOpacity(0.5);
    }
  }

  String? get _trailingIcon {
    switch (widget.buttonState) {
      case AnswerButtonState.selectedCorrect:
        return '✓';
      case AnswerButtonState.selectedWrong:
        return '✗';
      case AnswerButtonState.revealedCorrect:
        return '✓';
      case AnswerButtonState.normal:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _tapScaleAnim,
        _shakeAnim,
        _glowAnim,
      ]),
      builder: (context, child) {
        final glowColor = widget.buttonState == AnswerButtonState.selectedWrong
            ? SpaceTheme.redAlert
            : SpaceTheme.alienGreen;

        return Transform.translate(
          offset: Offset(_shakeAnim.value, 0),
          child: Transform.scale(
            scale: _tapScaleAnim.value,
            child: GestureDetector(
              onTap: _handleTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _borderColor.withOpacity(
                      widget.buttonState == AnswerButtonState.normal
                          ? 0.5
                          : 0.9,
                    ),
                    width: widget.buttonState == AnswerButtonState.normal
                        ? 1.5
                        : 2.5,
                  ),
                  boxShadow: widget.buttonState != AnswerButtonState.normal
                      ? [
                          BoxShadow(
                            color: glowColor.withOpacity(
                                0.3 + _glowAnim.value * 0.3),
                            blurRadius: 12 + _glowAnim.value * 12,
                            spreadRadius: 1 + _glowAnim.value * 2,
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                          ),
                        ],
                ),
                child: Row(
                  children: [
                    // Letter badge
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: _letterBgColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          widget.letter,
                          style: GoogleFonts.fredokaOne(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    // Answer text
                    Expanded(
                      child: Text(
                        widget.answerText,
                        style: GoogleFonts.nunito(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Trailing icon
                    if (_trailingIcon != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        _trailingIcon!,
                        style: TextStyle(
                          fontSize: 20,
                          color: widget.buttonState ==
                                  AnswerButtonState.selectedWrong
                              ? SpaceTheme.redAlert
                              : SpaceTheme.alienGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
