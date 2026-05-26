import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/space_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/battery_selection_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/mission_complete_screen.dart';

class MindBloomApp extends StatelessWidget {
  const MindBloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindBloom',
      debugShowCheckedModeBanner: false,
      theme: SpaceTheme.themeData,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/battery-selection': (context) => const BatterySelectionScreen(),
        '/practice': (context) => const PracticeScreen(),
        '/mission-complete': (context) => const MissionCompleteScreen(),
      },
    );
  }
}
