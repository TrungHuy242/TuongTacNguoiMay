import 'package:flutter/material.dart';

import 'onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const Week42App());
}

class Week42App extends StatelessWidget {
  const Week42App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week4_2',
      theme: AppTheme.lightTheme,
      home: const OnboardingScreen(),
    );
  }
}
