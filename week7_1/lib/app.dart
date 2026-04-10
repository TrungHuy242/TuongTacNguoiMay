import 'package:flutter/material.dart';

import 'screens/travlog_home_page.dart';
import 'theme/app_theme.dart';

class Week71App extends StatelessWidget {
  const Week71App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week7_1',
      theme: AppTheme.lightTheme,
      home: const TravlogHomePage(),
    );
  }
}
