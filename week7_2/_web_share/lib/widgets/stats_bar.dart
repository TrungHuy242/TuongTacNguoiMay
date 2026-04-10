import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class StatsBar extends StatelessWidget {
  const StatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SectionShell(
        color: Colors.white,
        top: 12,
        bottom: 24,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final tiny = constraints.maxWidth < 320;
            final spacing = tiny ? 12.0 : 22.0;

            return Wrap(
              spacing: spacing,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: AppData.partners.map((brand) {
                if (tiny) {
                  return SizedBox(
                    width: (constraints.maxWidth - spacing) / 2,
                    child: _BrandItem(
                      brand: brand,
                      compact: true,
                    ),
                  );
                }

                return _BrandItem(brand: brand);
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}

class _BrandItem extends StatelessWidget {
  final PartnerBrand brand;
  final bool compact;

  const _BrandItem({
    required this.brand,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(brand.icon, color: AppColors.darkSoft, size: compact ? 16 : 20),
        SizedBox(width: compact ? 6 : 8),
        Flexible(
          child: Text(
            brand.name,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.darkSoft,
              fontSize: compact ? 12 : 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}
