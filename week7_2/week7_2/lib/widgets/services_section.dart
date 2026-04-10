import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      color: Colors.white,
      top: 28,
      bottom: 44,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final rowLayout = constraints.maxWidth >= 560;
          final compact = constraints.maxWidth < 900;

          if (!rowLayout) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionEyebrow('SERVICES'),
                const SizedBox(height: 12),
                SectionHeading(
                  'Our top value\ncategories for you',
                  size: 26,
                ),
                const SizedBox(height: 24),
                _ServiceCards(compact: true),
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: compact ? constraints.maxWidth * 0.32 : 320,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionEyebrow('SERVICES'),
                    const SizedBox(height: 12),
                    SectionHeading(
                      'Our top value\ncategories for you',
                      size: compact ? 24 : 42,
                    ),
                  ],
                ),
              ),
              SizedBox(width: compact ? 14 : 28),
              Expanded(
                child: _ServiceCards(compact: compact),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ServiceCards extends StatelessWidget {
  final bool compact;

  const _ServiceCards({required this.compact});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = compact ? 12.0 : 20.0;
        final columns = constraints.maxWidth < 300 ? 2 : 3;
        final itemWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: AppData.services
              .map(
                (service) => SizedBox(
                  width: itemWidth,
                  child: _ServiceCard(
                    service: service,
                    compact: compact,
                    cardWidth: itemWidth,
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final bool compact;
  final double cardWidth;

  const _ServiceCard({
    required this.service,
    required this.compact,
    required this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final ultraCompact = cardWidth < 110;
    final iconBoxSize = ultraCompact
        ? 38.0
        : compact
            ? 52.0
            : 68.0;
    final padding = ultraCompact ? 10.0 : (compact ? 16.0 : 28.0);

    return SurfaceCard(
      highlighted: service.highlighted,
      padding: EdgeInsets.all(padding),
      borderRadius: BorderRadius.circular(ultraCompact ? 16 : (compact ? 20 : 28)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: iconBoxSize,
            height: iconBoxSize,
            decoration: BoxDecoration(
              color: service.accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(
                ultraCompact ? 12 : (compact ? 16 : 20),
              ),
            ),
            child: Icon(
              service.icon,
              color: service.accent,
              size: ultraCompact ? 18 : (compact ? 24 : 30),
            ),
          ),
          SizedBox(height: ultraCompact ? 10 : (compact ? 14 : 22)),
          Text(
            service.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.dark,
              fontSize: ultraCompact ? 11 : (compact ? 14 : 20),
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          SizedBox(height: ultraCompact ? 6 : (compact ? 8 : 12)),
          AppBodyText(
            service.description,
            textAlign: TextAlign.center,
            size: ultraCompact ? 9 : (compact ? 11 : 14),
            maxLines: ultraCompact ? 2 : 3,
          ),
        ],
      ),
    );
  }
}
