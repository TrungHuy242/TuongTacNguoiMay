import 'package:flutter/material.dart';

import '../models/pizza_order.dart';
import '../theme/app_theme.dart';
import 'pizza_illustration.dart';

class PizzaCard extends StatelessWidget {
  const PizzaCard({
    super.key,
    required this.suggestion,
    required this.onPressed,
  });

  final PizzaSuggestion suggestion;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPressed,
        child: Container(
          width: 238,
          padding: const EdgeInsets.all(12),
          decoration: ShapeDecoration(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Color(0xFFF3F4F6)),
              borderRadius: BorderRadius.circular(16),
            ),
            shadows: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 12,
                offset: Offset(0, 6),
                spreadRadius: -4,
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 76,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: suggestion.accentColor.withValues(alpha: 0.10),
                ),
                child: const Center(
                  child: PizzaArt(diameter: 64, shadow: false),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              suggestion.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.body(
                                size: 14,
                                weight: FontWeight.w700,
                                color: suggestion.accentColor,
                                height: 1.43,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.expand_more_rounded,
                            size: 16,
                            color: AppColors.textSoft,
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        suggestion.caloriesLabel,
                        style: AppTextStyles.body(
                          size: 10,
                          weight: FontWeight.w500,
                          color: AppColors.textSoft,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        suggestion.priceLabel,
                        style: AppTextStyles.body(
                          size: 10,
                          weight: FontWeight.w500,
                          color: AppColors.textSoft,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const PizzaRatingRow(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
