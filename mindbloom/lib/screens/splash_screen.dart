import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/space_theme.dart';
import '../widgets/animated_star_field.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _rocketController;
  late AnimationController _glowController;
  late Animation<double> _rocketY;
  late Animation<double> _glowAnim;

  @override
  void initState() {
    super.initState();

    _rocketController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _rocketY = Tween<double>(begin: 1.3, end: 0.0).animate(
      CurvedAnimation(
        parent: _rocketController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glowAnim = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Start rocket animation after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _rocketController.forward();
      }
    });

    // Navigate to home after 2.5s
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    });
  }

  @override
  void dispose() {
    _rocketController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: SpaceTheme.bgDeepStart,
      body: Stack(
        children: [
          // Animated background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: SpaceTheme.backgroundGradient,
            ),
          ),

          // Star field
          const AnimatedStarField(starCount: 100, shootingStarCount: 4),

          // Planet decorations
          Positioned(
            top: size.height * 0.06,
            right: -40,
            child: _buildPlanet(
              size: 130,
              color: const Color(0xFF7C3AED),
              ringColor: const Color(0xFF8B5CF6),
              hasRing: true,
            ),
          ),
          Positioned(
            bottom: size.height * 0.12,
            left: -30,
            child: _buildPlanet(
              size: 100,
              color: const Color(0xFF0284C7),
              ringColor: const Color(0xFF06B6D4),
              hasRing: false,
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 80),

                // Title "MindBloom"
                AnimatedBuilder(
                  animation: _glowAnim,
                  builder: (context, child) {
                    return Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: SpaceTheme.cosmicPurple
                                .withOpacity(0.4 * _glowAnim.value),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: child,
                    );
                  },
                  child: Text(
                    'MindBloom',
                    style: GoogleFonts.fredokaOne(
                      fontSize: 56,
                      color: Colors.white,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: SpaceTheme.cosmicPurple,
                          blurRadius: 20,
                        ),
                        Shadow(
                          color: SpaceTheme.cometBlue.withOpacity(0.6),
                          blurRadius: 40,
                        ),
                      ],
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 200.ms)
                    .slideY(begin: -0.3, end: 0, duration: 600.ms),

                const SizedBox(height: 12),

                // Subtitle
                Text(
                  'Train Your Brain 🧠',
                  style: GoogleFonts.nunito(
                    fontSize: 22,
                    color: SpaceTheme.cometBlue,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 500.ms)
                    .slideY(begin: 0.3, end: 0, duration: 600.ms),

                const Spacer(),

                // Rocket animation
                AnimatedBuilder(
                  animation: _rocketY,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, size.height * _rocketY.value),
                      child: child,
                    );
                  },
                  child: Column(
                    children: [
                      // Rocket glow + emoji
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: SpaceTheme.cosmicPurple.withOpacity(0.5),
                              blurRadius: 40,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const Text(
                          '🚀',
                          style: TextStyle(fontSize: 90),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Rocket exhaust
                      AnimatedBuilder(
                        animation: _glowAnim,
                        builder: (context, _) {
                          return Opacity(
                            opacity: 0.5 + _glowAnim.value * 0.5,
                            child: Container(
                              width: 8,
                              height: 30 * _glowAnim.value,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    SpaceTheme.orangeAccent.withOpacity(0.8),
                                    SpaceTheme.goldenStar.withOpacity(0),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Loading dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: SpaceTheme.cosmicPurple,
                          shape: BoxShape.circle,
                        ),
                      )
                          .animate(
                            onPlay: (controller) => controller.repeat(),
                          )
                          .fadeIn(
                            delay: Duration(milliseconds: 200 * i),
                            duration: 400.ms,
                          )
                          .then()
                          .fadeOut(duration: 400.ms),
                    );
                  }),
                )
                    .animate()
                    .fadeIn(delay: 800.ms, duration: 500.ms),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanet({
    required double size,
    required Color color,
    required Color ringColor,
    required bool hasRing,
  }) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Planet body
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.3, -0.3),
              colors: [
                color.withOpacity(0.9),
                color.withOpacity(0.5),
                color.withOpacity(0.2),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
        ),
        // Ring (if any)
        if (hasRing)
          Transform.rotate(
            angle: -pi / 6,
            child: Container(
              width: size * 1.6,
              height: size * 0.35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                border: Border.all(
                  color: ringColor.withOpacity(0.5),
                  width: 10,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
