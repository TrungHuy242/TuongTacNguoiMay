import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../theme/app_theme.dart';
import '../widgets/availability_dot.dart';
import '../widgets/cart_summary_bar.dart';
import '../widgets/phone_frame.dart';
import '../widgets/quantity_stepper.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.quantity,
    required this.subtotal,
    required this.onBack,
    required this.onDecreaseQuantity,
    required this.onIncreaseQuantity,
    required this.onOpenAddDialog,
  });

  final Meal meal;
  final int quantity;
  final double subtotal;
  final VoidCallback onBack;
  final VoidCallback onDecreaseQuantity;
  final VoidCallback onIncreaseQuantity;
  final VoidCallback onOpenAddDialog;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: Stack(
        children: [
          const Positioned(
            left: 0,
            top: 0,
            child: MockStatusBar(light: false, height: 32),
          ),
          Positioned(
            left: 0,
            top: 32,
            child: Image.asset(
              meal.resolvedDetailImagePath,
              width: 375,
              height: 345,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 17,
            top: 323,
            child: GestureDetector(
              onTap: onBack,
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.white,
                size: 34,
              ),
            ),
          ),
          const Positioned(
            right: 12,
            top: 323,
            child: Icon(Icons.favorite, color: AppColors.white, size: 33),
          ),
          Positioned(
            left: 29,
            top: 418,
            right: 29,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            meal.name,
                            style: AppTextStyles.poppins(
                              size: 24,
                              weight: FontWeight.w500,
                              color: AppColors.textPrimary.withValues(
                                alpha: 0.90,
                              ),
                              letterSpacing: 0.96,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: AvailabilityDot(
                              outerSize: 15,
                              innerSize: 5.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    QuantityStepper(
                      quantity: quantity,
                      onDecrease: onDecreaseQuantity,
                      onIncrease: onIncreaseQuantity,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Rs. ${meal.price.toStringAsFixed(0)}.00',
                  style: AppTextStyles.poppins(
                    size: 22,
                    weight: FontWeight.w700,
                    color: AppColors.primary,
                    letterSpacing: 0.88,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Recipe',
                  style: AppTextStyles.poppins(
                    size: 18,
                    weight: FontWeight.w600,
                    color: AppColors.textPrimary.withValues(alpha: 0.90),
                    letterSpacing: 0.72,
                  ),
                ),
                const SizedBox(height: 5),
                Text.rich(
                  TextSpan(
                    style: AppTextStyles.poppins(
                      size: 13,
                      weight: FontWeight.w500,
                      color: AppColors.textMuted.withValues(alpha: 0.72),
                      letterSpacing: 0.52,
                      height: 1.45,
                    ),
                    children: [
                      TextSpan(text: '${meal.description} '),
                      TextSpan(
                        text: 'more...',
                        style: AppTextStyles.poppins(
                          size: 13,
                          weight: FontWeight.w700,
                          color: AppColors.primary,
                          letterSpacing: 0.52,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 17),
                _InfoRow(
                  icon: Icons.favorite_border_rounded,
                  title: 'Location',
                  value: meal.location,
                ),
                const SizedBox(height: 18),
                _InfoRow(
                  icon: Icons.access_time_rounded,
                  title: 'Delivery Time',
                  value: meal.deliveryTime,
                ),
              ],
            ),
          ),
          Positioned(
            left: 30,
            right: 29,
            bottom: 21,
            child: CartSummaryBar(
              itemCount: quantity,
              totalPrice: subtotal,
              onTap: onOpenAddDialog,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border, width: 2),
          ),
          child: Icon(icon, color: AppColors.iconMuted, size: 24),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.poppins(
                  size: 18,
                  weight: FontWeight.w600,
                  color: AppColors.textPrimary.withValues(alpha: 0.90),
                  letterSpacing: 0.72,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                value,
                style: AppTextStyles.poppins(
                  size: 13,
                  weight: FontWeight.w500,
                  color: AppColors.textMuted.withValues(alpha: 0.72),
                  letterSpacing: 0.52,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
