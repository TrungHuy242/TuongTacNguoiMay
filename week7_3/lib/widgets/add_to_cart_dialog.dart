import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../theme/app_theme.dart';
import 'cart_summary_bar.dart';
import 'quantity_stepper.dart';

class AddToCartDialog extends StatefulWidget {
  const AddToCartDialog({
    super.key,
    required this.meal,
    required this.initialQuantity,
  });

  final Meal meal;
  final int initialQuantity;

  @override
  State<AddToCartDialog> createState() => _AddToCartDialogState();
}

class _AddToCartDialogState extends State<AddToCartDialog> {
  late int _quantity = widget.initialQuantity;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: 316,
        height: 287.69,
        padding: const EdgeInsets.fromLTRB(14, 40, 14, 48),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 9.13,
              offset: Offset(3.65, 3.65),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              'Add to Cart',
              style: AppTextStyles.poppins(
                size: 23.75,
                weight: FontWeight.w700,
                color: AppColors.textPrimary.withValues(alpha: 0.90),
                letterSpacing: 0.95,
              ),
            ),
            const SizedBox(height: 48),
            QuantityStepper(
              quantity: _quantity,
              buttonWidth: 27,
              buttonHeight: 26.5,
              middleWidth: 64,
              middleHeight: 27.4,
              textSize: 21.9,
              onDecrease: () {
                setState(() {
                  if (_quantity > 1) {
                    _quantity -= 1;
                  }
                });
              },
              onIncrease: () {
                setState(() {
                  _quantity += 1;
                });
              },
            ),
            const Spacer(),
            CartSummaryBar(
              itemCount: _quantity,
              totalPrice: widget.meal.price * _quantity,
              outlined: true,
              height: 38.36,
              onTap: () => Navigator.of(context).pop(_quantity),
            ),
          ],
        ),
      ),
    );
  }
}
