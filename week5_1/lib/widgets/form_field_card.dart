import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FormFieldCard extends StatelessWidget {
  const FormFieldCard({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 39,
      decoration: ShapeDecoration(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.inputBorder),
          borderRadius: BorderRadius.circular(13),
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: AppTextStyles.body(
          size: 14,
          weight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.2,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14),
          hintText: hintText,
          hintStyle: AppTextStyles.body(
            size: 14,
            weight: FontWeight.w400,
            color: Colors.black.withValues(alpha: 0.51),
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
