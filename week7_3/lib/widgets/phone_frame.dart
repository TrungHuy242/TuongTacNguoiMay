import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.frameBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: FittedBox(
                fit: BoxFit.contain,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: SizedBox(width: 375, height: 812, child: child),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class MockStatusBar extends StatelessWidget {
  const MockStatusBar({super.key, required this.light, this.height = 52});

  final bool light;
  final double height;

  @override
  Widget build(BuildContext context) {
    final color = light ? AppColors.white : AppColors.textPrimary;
    final top = height <= 36 ? 10.0 : 16.0;

    return SizedBox(
      width: 375,
      height: height,
      child: Stack(
        children: [
          Positioned(
            left: 22,
            top: top - 1,
            child: Text(
              '9:41',
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: top,
            child: Row(
              children: [
                Icon(Icons.signal_cellular_alt_rounded, color: color, size: 17),
                const SizedBox(width: 4),
                Icon(Icons.wifi_rounded, color: color, size: 15),
                const SizedBox(width: 6),
                _BatteryGlyph(color: color),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BatteryGlyph extends StatelessWidget {
  const _BatteryGlyph({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 11,
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 1.2),
            borderRadius: BorderRadius.circular(3),
          ),
          padding: const EdgeInsets.all(1.3),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 15,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        Container(
          width: 1.8,
          height: 4,
          margin: const EdgeInsets.only(left: 2),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}
