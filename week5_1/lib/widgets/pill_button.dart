import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum PizzaPillStyle { filled, outlined, light }

class PizzaPillButton extends StatelessWidget {
  const PizzaPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = PizzaPillStyle.filled,
    this.padding,
  });

  final String label;
  final VoidCallback onPressed;
  final PizzaPillStyle style;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final isFilled = style == PizzaPillStyle.filled;
    final isLight = style == PizzaPillStyle.light;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: ShapeDecoration(
            color: isFilled
                ? AppColors.primary
                : isLight
                ? AppColors.white.withValues(alpha: 0.2)
                : AppColors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: isFilled ? 0 : 2,
                color: isLight ? AppColors.white : AppColors.primary,
              ),
              borderRadius: BorderRadius.circular(999),
            ),
            shadows: isFilled
                ? const [
                    BoxShadow(
                      color: Color(0x33E91E42),
                      blurRadius: 18,
                      offset: Offset(0, 10),
                      spreadRadius: -6,
                    ),
                  ]
                : const [],
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.body(
                size: 14,
                weight: FontWeight.w700,
                color: isFilled || isLight
                    ? AppColors.white
                    : AppColors.primary,
                height: 1.43,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
