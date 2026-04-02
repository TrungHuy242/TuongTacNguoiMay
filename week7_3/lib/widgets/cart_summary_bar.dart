import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CartSummaryBar extends StatelessWidget {
  const CartSummaryBar({
    super.key,
    required this.itemCount,
    required this.totalPrice,
    this.onTap,
    this.outlined = false,
    this.height = 42,
  });

  final int itemCount;
  final double totalPrice;
  final VoidCallback? onTap;
  final bool outlined;
  final double height;

  String get _itemsLabel => itemCount == 1 ? '1 item' : '$itemCount items';

  @override
  Widget build(BuildContext context) {
    final foreground = outlined ? AppColors.black : const Color(0xFFF8F2F2);
    final baseSize = outlined ? 13.7 : 15.0;
    final majorSize = outlined ? 16.4 : 18.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 28),
        decoration: BoxDecoration(
          color: outlined ? AppColors.surface : AppColors.primary,
          borderRadius: BorderRadius.circular(100),
          border: outlined ? Border.all(color: AppColors.black) : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _itemsLabel,
                textAlign: TextAlign.center,
                style: AppTextStyles.poppins(
                  size: baseSize,
                  weight: FontWeight.w600,
                  color: foreground,
                  letterSpacing: baseSize * 0.04,
                ),
              ),
            ),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: AppTextStyles.poppins(
                    size: baseSize,
                    weight: FontWeight.w600,
                    color: foreground,
                    letterSpacing: baseSize * 0.04,
                  ),
                  children: [
                    TextSpan(
                      text: 'Rs',
                      style: AppTextStyles.poppins(
                        size: majorSize,
                        weight: FontWeight.w500,
                        color: foreground,
                      ),
                    ),
                    TextSpan(
                      text: '. ${totalPrice.toStringAsFixed(0)}',
                      style: AppTextStyles.poppins(
                        size: majorSize,
                        weight: FontWeight.w700,
                        color: foreground,
                      ),
                    ),
                    TextSpan(text: '.00'),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
