import 'package:flutter/material.dart';

import '../app_assets.dart';
import 'home.dart';

class SpaskScreen extends StatelessWidget {
  const SpaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder<void>(
              pageBuilder: (_, __, ___) => const HomeScreen(),
              transitionsBuilder: (_, animation, __, child) =>
                  FadeTransition(opacity: animation, child: child),
              transitionDuration: const Duration(milliseconds: 450),
            ),
          );
        },
        child: Center(
          child: SizedBox(
            width: 390,
            height: 844,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  AppAssets.splashBackground,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
                Container(color: const Color(0xFFD92E1C).withOpacity(0.78)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.orange.withOpacity(0.18),
                        Colors.transparent,
                        const Color(0xFFAF1F14).withOpacity(0.26),
                      ],
                    ),
                  ),
                ),
                const Positioned(
                  top: 120,
                  left: 0,
                  right: 0,
                  child: _SplashBrand(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashBrand extends StatelessWidget {
  const _SplashBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.splashLogo,
          width: 150,
          height: 130,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 14),
        Container(width: 90, height: 5, color: Colors.white),
        const SizedBox(height: 10),
        Container(width: 90, height: 5, color: Colors.white),
      ],
    );
  }
}
