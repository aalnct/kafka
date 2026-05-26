import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/space_theme.dart';
import '../widgets/animated_star_field.dart';
import '../widgets/space_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedGrade = 3;
  late AnimationController _planetRotateController;
  late AnimationController _streakGlowController;
  late Animation<double> _streakGlow;

  @override
  void initState() {
    super.initState();
    _planetRotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _streakGlowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _streakGlow = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _streakGlowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _planetRotateController.dispose();
    _streakGlowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: SpaceTheme.bgDeepStart,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: SpaceTheme.backgroundGradient,
            ),
          ),

          // Star field
          const AnimatedStarField(starCount: 80),

          // Decorative planet - top right
          Positioned(
            top: size.height * 0.08,
            right: -50,
            child: _buildDecorativePlanet(130, SpaceTheme.cosmicPurple),
          ),

          // Small decorative planet - bottom left
          Positioned(
            bottom: size.height * 0.2,
            left: -25,
            child: _buildDecorativePlanet(80, SpaceTheme.cometBlue),
          ),

          // Main scrollable content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: size.height - 80),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // ── Streak Badge ──────────────────────────────────
                    AnimatedBuilder(
                      animation: _streakGlow,
                      builder: (context, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color:
                                SpaceTheme.goldenStar.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: SpaceTheme.goldenStar
                                  .withOpacity(0.4 * _streakGlow.value),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: SpaceTheme.goldenStar
                                    .withOpacity(0.2 * _streakGlow.value),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: child,
                        );
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 8),
                          Text(
                            '5 Day Streak!',
                            style: GoogleFonts.nunito(
                              fontSize: 16,
                              color: SpaceTheme.goldenStar,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.3),

                    const SizedBox(height: 28),

                    // ── MindBloom Title ───────────────────────────────
                    Text(
                      'MindBloom',
                      style: GoogleFonts.fredokaOne(
                        fontSize: 42,
                        color: Colors.white,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(
                            color: SpaceTheme.cosmicPurple,
                            blurRadius: 15,
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 100.ms, duration: 600.ms)
                        .slideY(begin: -0.2),

                    Text(
                      'Space Academy',
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        color: SpaceTheme.cometBlue,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 30),

                    // ── Planet Illustration ───────────────────────────
                    _buildPlanetIllustration(size)
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 700.ms)
                        .scale(begin: const Offset(0.8, 0.8)),

                    const SizedBox(height: 36),

                    // ── START MISSION Button ──────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: SpaceButton(
                        label: 'START MISSION 🚀',
                        width: double.infinity,
                        height: 70,
                        fontSize: 22,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/battery-selection',
                            arguments: {'grade': _selectedGrade},
                          );
                        },
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 500.ms)
                        .slideY(begin: 0.3),

                    const SizedBox(height: 32),

                    // ── Grade Selector ────────────────────────────────
                    Text(
                      'Select Grade',
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        color: SpaceTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ).animate().fadeIn(delay: 500.ms),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [2, 3, 4, 5].map((grade) {
                        return _buildGradeBadge(grade);
                      }).toList(),
                    ).animate().fadeIn(delay: 550.ms),

                    const SizedBox(height: 36),

                    // ── Parent Dashboard link ─────────────────────────
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                '👨‍👩‍👧 Parent Dashboard coming soon!'),
                            backgroundColor: SpaceTheme.cosmicPurple,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Text(
                        'Parent Dashboard 👨‍👩‍👧',
                        style: GoogleFonts.nunito(
                          fontSize: 14,
                          color: SpaceTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: SpaceTheme.textSecondary,
                        ),
                      ),
                    ).animate().fadeIn(delay: 600.ms),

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

  Widget _buildPlanetIllustration(Size size) {
    final planetSize = size.width * 0.48;
    return SizedBox(
      width: planetSize + 60,
      height: planetSize + 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          AnimatedBuilder(
            animation: _planetRotateController,
            builder: (context, child) {
              return Transform.rotate(
                angle: _planetRotateController.value * 2 * pi,
                child: child,
              );
            },
            child: Container(
              width: planetSize + 50,
              height: planetSize + 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    SpaceTheme.cosmicPurple.withOpacity(0),
                    SpaceTheme.cometBlue.withOpacity(0.3),
                    SpaceTheme.cosmicPurple.withOpacity(0),
                    SpaceTheme.goldenStar.withOpacity(0.2),
                    SpaceTheme.cosmicPurple.withOpacity(0),
                  ],
                ),
              ),
            ),
          ),

          // Planet ring
          Transform.rotate(
            angle: -pi / 6,
            child: Container(
              width: planetSize * 1.5,
              height: planetSize * 0.35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(planetSize),
                border: Border.all(
                  color: SpaceTheme.cosmicPurple.withOpacity(0.6),
                  width: 12,
                ),
                boxShadow: [
                  BoxShadow(
                    color: SpaceTheme.cosmicPurple.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // Planet body
          Container(
            width: planetSize,
            height: planetSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                center: Alignment(-0.3, -0.4),
                radius: 0.9,
                colors: [
                  Color(0xFF7C3AED),
                  Color(0xFF4C1D95),
                  Color(0xFF1E0A5C),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: SpaceTheme.cosmicPurple.withOpacity(0.5),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Stack(
              children: [
                // Surface details
                Positioned(
                  top: planetSize * 0.2,
                  left: planetSize * 0.15,
                  child: Container(
                    width: planetSize * 0.35,
                    height: planetSize * 0.12,
                    decoration: BoxDecoration(
                      color: SpaceTheme.cosmicPurple.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(planetSize),
                    ),
                  ),
                ),
                Positioned(
                  top: planetSize * 0.45,
                  left: planetSize * 0.25,
                  child: Container(
                    width: planetSize * 0.5,
                    height: planetSize * 0.1,
                    decoration: BoxDecoration(
                      color: SpaceTheme.cometBlue.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(planetSize),
                    ),
                  ),
                ),
                // Rocket on the planet
                const Align(
                  alignment: Alignment.center,
                  child: Text('🚀', style: TextStyle(fontSize: 36)),
                ),
              ],
            ),
          ),

          // Orbiting star
          AnimatedBuilder(
            animation: _planetRotateController,
            builder: (context, child) {
              final angle = _planetRotateController.value * 2 * pi;
              final orbitR = planetSize * 0.65;
              return Positioned(
                left: (planetSize + 60) / 2 + orbitR * cos(angle) - 16,
                top: (planetSize + 60) / 2 + orbitR * sin(angle) * 0.4 - 16,
                child: const Text('⭐', style: TextStyle(fontSize: 22)),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGradeBadge(int grade) {
    final isSelected = grade == _selectedGrade;
    return GestureDetector(
      onTap: () => setState(() => _selectedGrade = grade),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: isSelected ? SpaceTheme.primaryButtonGradient : null,
          color: isSelected ? null : SpaceTheme.cardGlass,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? SpaceTheme.cosmicPurple
                : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: SpaceTheme.cosmicPurple.withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'G$grade',
              style: GoogleFonts.fredokaOne(
                fontSize: 16,
                color: isSelected ? Colors.white : SpaceTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecorativePlanet(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.3, -0.3),
          colors: [
            color.withOpacity(0.7),
            color.withOpacity(0.3),
            color.withOpacity(0.05),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
    );
  }
}
