import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/phone_frame.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.primary,
      child: Stack(
        children: [
          const Positioned(left: 0, top: 0, child: MockStatusBar(light: true)),
          Positioned(
            left: 48,
            top: 141,
            child: ClipOval(
              child: Image.asset(
                'assets/images/splash_meal.png',
                width: 283,
                height: 272,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 33,
            top: 503,
            child: SizedBox(
              width: 309,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Food Ordering App',
                  maxLines: 1,
                  softWrap: false,
                  style: AppTextStyles.workSans(
                    size: 34,
                    weight: FontWeight.w700,
                    color: AppColors.white,
                    letterSpacing: -0.68,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 33,
            top: 616,
            child: GestureDetector(
              onTap: onStart,
              child: Container(
                width: 309,
                height: 61,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  'Get a meal',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.inter(
                    size: 24,
                    weight: FontWeight.w700,
                    color: AppColors.black.withValues(alpha: 0.80),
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
