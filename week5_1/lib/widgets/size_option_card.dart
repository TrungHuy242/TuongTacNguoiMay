import 'package:flutter/material.dart';

import '../models/pizza_order.dart';
import '../theme/app_theme.dart';
import 'pizza_illustration.dart';

class SizeOptionCard extends StatelessWidget {
  const SizeOptionCard({
    super.key,
    required this.size,
    required this.selected,
    required this.onPressed,
  });

  final PizzaSize size;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
          decoration: ShapeDecoration(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: selected ? 1.5 : 1,
                color: selected ? AppColors.primary : const Color(0x1AE81A3F),
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            shadows: selected
                ? const []
                : const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                      spreadRadius: -6,
                    ),
                  ],
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 180),
                  opacity: selected ? 1 : 0,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: PizzaArt(
                    diameter: size == PizzaSize.small
                        ? 58
                        : size == PizzaSize.medium
                        ? 78
                        : 92,
                    centerLabel: size.inchesLabel,
                    shadow: false,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                size.label,
                style: AppTextStyles.body(
                  size: 14,
                  weight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
