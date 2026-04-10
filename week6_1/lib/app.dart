import 'package:flutter/material.dart';

import 'screens/weather_carousel_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/watch_frame.dart';

class Week61App extends StatelessWidget {
  const Week61App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week6_1',
      theme: AppTheme.lightTheme,
      home: const Week61PrototypePage(),
    );
  }
}

class Week61PrototypePage extends StatelessWidget {
  const Week61PrototypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const WatchFrame(child: WeatherCarouselScreen());
  }
}
