import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../theme/app_theme.dart';
import 'availability_dot.dart';

class MealCard extends StatelessWidget {
  const MealCard({
    super.key,
    required this.meal,
    required this.onTap,
    required this.onAdd,
  });

  final Meal meal;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final heartColor = meal.isFavorite
        ? const Color(0xFFFF2424)
        : AppColors.favoriteGrey;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 147,
            height: 199,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              children: [
                const Positioned(left: 10, top: 11, child: AvailabilityDot()),
                Positioned(
                  right: 9,
                  top: 9,
                  child: Icon(Icons.favorite, color: heartColor, size: 20),
                ),
                Positioned(
                  left: 21,
                  top: 33,
                  child: ClipOval(
                    child: Image.asset(
                      meal.cardImagePath,
                      width: 105.25,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  top: 152,
                  child: Text(
                    meal.name,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.poppins(
                      size: 12,
                      weight: FontWeight.w600,
                      color: AppColors.black,
                      letterSpacing: 0.48,
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  top: 170,
                  child: Text(
                    'Rs. ${meal.price.toStringAsFixed(0)}.00',
                    style: AppTextStyles.poppins(
                      size: 14,
                      weight: FontWeight.w600,
                      color: AppColors.primary,
                      letterSpacing: 0.14,
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 14,
                  child: GestureDetector(
                    onTap: onAdd,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: meal.mutedAction
                            ? AppColors.border
                            : AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 16,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (meal.badgeLabel != null)
            Positioned(
              left: 29,
              top: -12,
              child: Container(
                width: 83,
                height: 23,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.discount,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  meal.badgeLabel!,
                  style: AppTextStyles.poppins(
                    size: 13,
                    weight: FontWeight.w400,
                    color: AppColors.white,
                    letterSpacing: 0.52,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
