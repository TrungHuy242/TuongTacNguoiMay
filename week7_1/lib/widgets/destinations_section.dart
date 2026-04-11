import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class DestinationsSection extends StatelessWidget {
  const DestinationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      color: AppColors.background,
      top: 32,
      bottom: 40,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 640;
              final stackedHeader = constraints.maxWidth < 420;

              if (stackedHeader) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SectionEyebrow('TOP DESTINATION'),
                    SizedBox(height: 12),
                    SectionHeading(
                      'Explore top destination',
                      size: 24,
                    ),
                    SizedBox(height: 14),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppCircleIconButton(
                          icon: Icons.arrow_back_rounded,
                          size: 40,
                        ),
                        SizedBox(width: 10),
                        AppCircleIconButton(
                          icon: Icons.arrow_forward_rounded,
                          size: 40,
                          backgroundColor: AppColors.purple,
                          iconColor: Colors.white,
                          outlined: false,
                        ),
                      ],
                    ),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionEyebrow('TOP DESTINATION'),
                        const SizedBox(height: 12),
                        SectionHeading(
                          'Explore top destination',
                          size: compact ? 24 : 40,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: compact ? 12 : 18),
                  AppCircleIconButton(
                    icon: Icons.arrow_back_rounded,
                    size: compact ? 42 : 52,
                  ),
                  const SizedBox(width: 10),
                  AppCircleIconButton(
                    icon: Icons.arrow_forward_rounded,
                    size: compact ? 42 : 52,
                    backgroundColor: AppColors.purple,
                    iconColor: Colors.white,
                    outlined: false,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final spacing = constraints.maxWidth < 640 ? 12.0 : 20.0;
              final compact = constraints.maxWidth < 640;
              final columns = constraints.maxWidth < 420
                  ? 1
                  : constraints.maxWidth < 760
                      ? 2
                      : 3;
              final itemWidth =
                  (constraints.maxWidth - (spacing * (columns - 1))) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: AppData.destinations
                    .map(
                      (destination) => SizedBox(
                        width: itemWidth,
                        child: _DestinationCard(
                          destination: destination,
                          compact: compact,
                          cardWidth: itemWidth,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final Destination destination;
  final bool compact;
  final double cardWidth;

  const _DestinationCard({
    required this.destination,
    required this.compact,
    required this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final narrow = cardWidth < 180;

    return SurfaceCard(
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(narrow ? 18 : (compact ? 20 : 28)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: narrow ? 1.15 : (compact ? 0.95 : 1.08),
            child: AppRemoteImage(
              imageUrl: destination.imageUrl,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(narrow ? 18 : (compact ? 20 : 28)),
                topRight: Radius.circular(narrow ? 18 : (compact ? 20 : 28)),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(narrow ? 10 : (compact ? 12 : 22)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (narrow)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        destination.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.dark,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        destination.priceLabel,
                        style: const TextStyle(
                          color: AppColors.pink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          destination.name,
                          maxLines: compact ? 3 : 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.dark,
                            fontSize: compact ? 11 : 18,
                            fontWeight: FontWeight.w800,
                            height: 1.25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        destination.priceLabel,
                        style: TextStyle(
                          color: AppColors.pink,
                          fontSize: compact ? 10 : 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: narrow ? 4 : (compact ? 6 : 10)),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      color: AppColors.muted,
                      size: narrow ? 12 : 14,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        destination.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: narrow ? 11 : (compact ? 10 : 13),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: narrow ? 6 : (compact ? 8 : 14)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      destination.rating.toStringAsFixed(1),
                      style: TextStyle(
                        color: AppColors.orange,
                        fontSize: narrow ? 12 : (compact ? 11 : 16),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(width: narrow ? 4 : 6),
                    Icon(
                      Icons.star_rounded,
                      color: AppColors.yellow,
                      size: narrow ? 12 : (compact ? 14 : 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
