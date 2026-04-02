import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'theme/app_theme.dart';

enum StatusBarTone { light, dark }

class PhoneMockupScaffold extends StatelessWidget {
  const PhoneMockupScaffold({
    super.key,
    required this.backgroundColor,
    required this.child,
  });

  final Color backgroundColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: FittedBox(
              fit: BoxFit.contain,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(width: 375, height: 812, child: child),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SvgAsset extends StatelessWidget {
  const SvgAsset(
    this.assetPath, {
    super.key,
    required this.width,
    required this.height,
    this.fit = BoxFit.contain,
  });

  final String assetPath;
  final double width;
  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(assetPath, width: width, height: height, fit: fit);
  }
}

class MockStatusBar extends StatelessWidget {
  const MockStatusBar({super.key, required this.tone});

  final StatusBarTone tone;

  String _asset(String name) {
    final folder = tone == StatusBarTone.light ? 'light' : 'dark';
    return 'assets/status/$folder/$name.svg';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 375,
      height: 44,
      child: Stack(
        children: [
          Positioned(
            left: 12,
            top: 12,
            child: SvgAsset(_asset('time'), width: 52, height: 21),
          ),
          Positioned(
            right: 27,
            top: 17.33,
            child: SvgAsset(
              _asset('battery_outline'),
              width: 22,
              height: 11.33,
            ),
          ),
          Positioned(
            right: 24.67,
            top: 21,
            child: SvgAsset(_asset('battery_cap'), width: 1.33, height: 4),
          ),
          Positioned(
            right: 29,
            top: 19.33,
            child: SvgAsset(_asset('battery_fill'), width: 18, height: 7.33),
          ),
          Positioned(
            right: 54.03,
            top: 17.33,
            child: SvgAsset(_asset('wifi'), width: 15.27, height: 10.97),
          ),
          Positioned(
            right: 74.33,
            top: 17.67,
            child: SvgAsset(_asset('mobile_signal'), width: 17, height: 10.67),
          ),
        ],
      ),
    );
  }
}

class HomeIndicator extends StatelessWidget {
  const HomeIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 375,
      height: 34,
      child: Stack(
        children: const [
          Positioned(
            left: 121,
            top: 21,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.all(Radius.circular(100)),
              ),
              child: SizedBox(width: 134, height: 5),
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.leading,
    this.width = 327,
    this.height = 56,
  });

  final String label;
  final VoidCallback onTap;
  final Widget? leading;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Text(
              label,
              style: AppTextStyles.inter(
                size: 16,
                weight: FontWeight.w600,
                height: 1.5,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
