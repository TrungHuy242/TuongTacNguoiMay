import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
    this.buttonWidth = 26,
    this.buttonHeight = 25,
    this.middleWidth = 56,
    this.middleHeight = 24,
    this.textSize = 18,
    this.gap = 0,
  });

  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final double buttonWidth;
  final double buttonHeight;
  final double middleWidth;
  final double middleHeight;
  final double textSize;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepperButton(
          width: buttonWidth,
          height: buttonHeight,
          color: AppColors.border,
          icon: Icons.remove,
          onTap: onDecrease,
        ),
        SizedBox(width: gap),
        Container(
          width: middleWidth,
          height: middleHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.quantityFill,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            '$quantity',
            style: AppTextStyles.poppins(
              size: textSize,
              weight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(width: gap),
        _StepperButton(
          width: buttonWidth,
          height: buttonHeight,
          color: AppColors.primary,
          icon: Icons.add,
          onTap: onIncrease,
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.width,
    required this.height,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final double width;
  final double height;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
        child: Icon(icon, color: AppColors.white, size: height * 0.82),
      ),
    );
  }
}
