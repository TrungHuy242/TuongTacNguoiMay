import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_thheme.dart';

void main() {
  runApp(const TravlogApp());
}

class TravlogApp extends StatelessWidget {
  const TravlogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travlog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const HomeScreen(),
    );
  }
}
