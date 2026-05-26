import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/space_theme.dart';
import '../widgets/animated_star_field.dart';

class _BatteryOption {
  final String emoji;
  final String title;
  final String subtitle;
  final String description;
  final String key;
  final LinearGradient gradient;
  final Color glowColor;

  const _BatteryOption({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.key,
    required this.gradient,
    required this.glowColor,
  });
}

const _batteries = [
  _BatteryOption(
    emoji: '📖',
    title: 'WORD POWER',
    subtitle: 'Verbal',
    description: 'Analogies, Sentences & Word Groups — Master the power of words!',
    key: 'verbal',
    gradient: SpaceTheme.verbalGradient,
    glowColor: SpaceTheme.cosmicPurple,
  ),
  _BatteryOption(
    emoji: '🔢',
    title: 'NUMBER NINJA',
    subtitle: 'Quantitative',
    description: 'Number Series & Puzzles — Become a math warrior!',
    key: 'quantitative',
    gradient: SpaceTheme.quantGradient,
    glowColor: SpaceTheme.cometBlue,
  ),
  _BatteryOption(
    emoji: '🔷',
    title: 'SHAPE MASTER',
    subtitle: 'Nonverbal',
    description: 'Figure & Pattern Classification — See the hidden patterns!',
    key: 'nonverbal',
    gradient: SpaceTheme.nonverbalGradient,
    glowColor: SpaceTheme.orangeAccent,
  ),
  _BatteryOption(
    emoji: '⭐',
    title: 'FULL MISSION',
    subtitle: 'All Batteries',
    description: 'Face ALL question types! The ultimate space cadet challenge!',
    key: 'full',
    gradient: SpaceTheme.fullMissionGradient,
    glowColor: SpaceTheme.goldenStar,
  ),
];

class BatterySelectionScreen extends StatefulWidget {
  const BatterySelectionScreen({super.key});

  @override
  State<BatterySelectionScreen> createState() =>
      _BatterySelectionScreenState();
}

class _BatterySelectionScreenState extends State<BatterySelectionScreen>
    with TickerProviderStateMixin {
  String? _selectedKey;
  late List<AnimationController> _cardControllers;
  late List<Animation<double>> _cardScales;

  @override
  void initState() {
    super.initState();
    _cardControllers = List.generate(_batteries.length, (i) {
      return AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 200),
      );
    });
    _cardScales = _cardControllers.map((c) {
      return Tween<double>(begin: 1.0, end: 0.96).animate(
        CurvedAnimation(parent: c, curve: Curves.easeInOut),
      );
    }).toList();
  }

  @override
  void dispose() {
    for (final c in _cardControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _selectBattery(int index) {
    setState(() => _selectedKey = _batteries[index].key);
    _cardControllers[index].forward().then((_) {
      _cardControllers[index].reverse();
    });
  }

  void _startMission() {
    if (_selectedKey == null) return;
    Navigator.pushNamed(
      context,
      '/practice',
      arguments: {'batteryChoice': _selectedKey},
    );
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
          const AnimatedStarField(starCount: 70),

          SafeArea(
            child: Column(
              children: [
                // AppBar area
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: SpaceTheme.cardGlass,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: SpaceTheme.cardGlassBorder,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Choose Your Mission',
                          style: GoogleFonts.fredokaOne(
                            fontSize: 26,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms),

                const SizedBox(height: 8),

                Text(
                  'Pick a training module and blast off! 🚀',
                  style: GoogleFonts.nunito(
                    fontSize: 15,
                    color: SpaceTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 100.ms),

                const SizedBox(height: 20),

                // Battery cards
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        ..._batteries.asMap().entries.map((entry) {
                          final i = entry.key;
                          final battery = entry.value;
                          return _BatteryCard(
                            battery: battery,
                            isSelected: _selectedKey == battery.key,
                            scaleAnimation: _cardScales[i],
                            onTap: () => _selectBattery(i),
                            animationDelay:
                                Duration(milliseconds: 150 + i * 100),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                // Mission Briefing + Launch button
                if (_selectedKey != null)
                  _buildMissionBriefing()
                      .animate()
                      .fadeIn(duration: 300.ms)
                      .slideY(begin: 0.3),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionBriefing() {
    final battery = _batteries.firstWhere((b) => b.key == _selectedKey);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: SpaceTheme.cardGlass,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: battery.glowColor.withOpacity(0.4),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Text(battery.emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mission Briefing',
                        style: GoogleFonts.fredokaOne(
                          fontSize: 14,
                          color: battery.glowColor,
                        ),
                      ),
                      Text(
                        battery.description,
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.85),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: _startMission,
            child: Container(
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                gradient: battery.gradient,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: battery.glowColor.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'LAUNCH MISSION! 🚀',
                  style: GoogleFonts.fredokaOne(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BatteryCard extends StatelessWidget {
  final _BatteryOption battery;
  final bool isSelected;
  final Animation<double> scaleAnimation;
  final VoidCallback onTap;
  final Duration animationDelay;

  const _BatteryCard({
    required this.battery,
    required this.isSelected,
    required this.scaleAnimation,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: scaleAnimation.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: isSelected
                ? battery.gradient
                : null,
            color: isSelected ? null : SpaceTheme.cardGlass,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? battery.glowColor
                  : Colors.white.withOpacity(0.15),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: battery.glowColor.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 3,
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
              // Emoji icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.2)
                      : battery.glowColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    battery.emoji,
                    style: const TextStyle(fontSize: 30),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      battery.title,
                      style: GoogleFonts.fredokaOne(
                        fontSize: 20,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      battery.subtitle,
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        color: isSelected
                            ? Colors.white.withOpacity(0.8)
                            : SpaceTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Arrow / check
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.25)
                      : Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isSelected ? Icons.check_rounded : Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(delay: animationDelay, duration: 400.ms)
            .slideX(begin: 0.2, end: 0, delay: animationDelay),
      ),
    );
  }
}
