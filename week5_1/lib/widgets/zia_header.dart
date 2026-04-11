import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ZiaHeader extends StatelessWidget {
  const ZiaHeader({
    super.key,
    required this.leadingIcon,
    required this.onLeadingPressed,
    this.trailing = const _CartAction(),
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
  });

  final IconData leadingIcon;
  final VoidCallback onLeadingPressed;
  final Widget trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: padding,
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          _ActionButton(icon: leadingIcon, onPressed: onLeadingPressed),
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text("Zia's Pizza", style: AppTextStyles.brand()),
              ),
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: IconButton(
        padding: EdgeInsets.zero,
        splashRadius: 20,
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }
}

class _CartAction extends StatelessWidget {
  const _CartAction();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            splashRadius: 20,
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_bag_outlined,
              size: 22,
              color: AppColors.textPrimary,
            ),
          ),
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
