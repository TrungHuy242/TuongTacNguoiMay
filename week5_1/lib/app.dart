import 'package:flutter/material.dart';

import 'screens/pizza_prototype_page.dart';
import 'theme/app_theme.dart';

class Week51App extends StatelessWidget {
  const Week51App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week5_1',
      theme: AppTheme.lightTheme,
      home: const PizzaPrototypePage(),
    );
  }
}
