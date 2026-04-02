import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AvailabilityDot extends StatelessWidget {
  const AvailabilityDot({
    super.key,
    this.outerSize = 18,
    this.innerSize = 8,
    this.borderWidth = 3,
  });

  final double outerSize;
  final double innerSize;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: outerSize,
      height: outerSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: outerSize,
            height: outerSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: borderWidth),
            ),
          ),
          Container(
            width: innerSize,
            height: innerSize,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
