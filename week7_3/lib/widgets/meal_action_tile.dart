import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class MealActionTile extends StatelessWidget {
  const MealActionTile({
    super.key,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.showDot = false,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 52,
            height: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                width: 2,
                color: selected ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Icon(
              icon,
              size: 27,
              color: selected ? AppColors.primary : AppColors.iconMuted,
            ),
          ),
          if (showDot)
            const Positioned(
              right: 8,
              top: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: SizedBox(width: 8, height: 8),
              ),
            ),
        ],
      ),
    );
  }
}
