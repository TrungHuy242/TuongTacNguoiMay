import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width >= 1200
        ? 68.0
        : width >= 900
            ? 56.0
            : width >= 640
                ? 42.0
                : 28.0;
    final sideBySide = width >= 520;

    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned(
            left: -120,
            top: -100,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: -80,
            top: 70,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: AppColors.yellow.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 48,
            top: 160,
            child: const DecorativeDots(
              rows: 5,
              columns: 5,
              color: AppColors.orange,
            ),
          ),
          SectionShell(
            color: Colors.white,
            top: width >= 640 ? 44 : 28,
            bottom: width >= 640 ? 42 : 30,
            child: sideBySide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: width >= 900 ? 11 : 10,
                        child: _HeroContent(titleSize: titleSize),
                      ),
                      SizedBox(width: width >= 900 ? 34 : 16),
                      Expanded(
                        flex: width >= 900 ? 10 : 9,
                        child: _HeroVisual(compact: width < 900),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _HeroContent(titleSize: titleSize),
                      const SizedBox(height: 28),
                      const _HeroVisual(compact: true),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  final double titleSize;

  const _HeroContent({required this.titleSize});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 640;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FloatingChip(
          label: 'Explore the world!',
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          leading: const Icon(
            Icons.travel_explore_rounded,
            color: AppColors.pink,
            size: 18,
          ),
        ),
        SizedBox(height: compact ? 20 : 28),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: compact ? 250 : 560),
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w900,
                color: AppColors.dark,
                height: 1.03,
                letterSpacing: -1.4,
              ),
              children: const [
                TextSpan(text: 'Travel '),
                TextSpan(
                  text: 'top\ndestination',
                  style: TextStyle(color: AppColors.pink),
                ),
                TextSpan(text: '\nof the world'),
              ],
            ),
          ),
        ),
        SizedBox(height: compact ? 14 : 20),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: compact ? 260 : 480),
          child: AppBodyText(
            'We always make our customer happy by providing as many choices as possible.',
            size: compact ? 13 : 17,
          ),
        ),
        SizedBox(height: compact ? 20 : 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppPillButton(
              label: 'Get Started',
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 18 : 28,
                vertical: compact ? 12 : 16,
              ),
              fontSize: compact ? 13 : 15,
            ),
            AppPillButton(
              label: 'Watch Demo',
              backgroundColor: Colors.white,
              foregroundColor: AppColors.darkSoft,
              outlined: true,
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 16 : 24,
                vertical: compact ? 10 : 14,
              ),
              fontSize: compact ? 13 : 14,
              leading: Container(
                width: compact ? 24 : 28,
                height: compact ? 24 : 28,
                decoration: const BoxDecoration(
                  color: AppColors.purple,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroVisual extends StatelessWidget {
  final bool compact;

  const _HeroVisual({required this.compact});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: compact ? 0.86 : 0.98,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: compact ? 22 : 28,
            left: compact ? 34 : 62,
            right: compact ? 26 : 52,
            child: AspectRatio(
              aspectRatio: compact ? 0.74 : 0.82,
              child: AppRemoteImage(
                imageUrl: AppData.heroTopImage,
                borderRadius: BorderRadius.circular(compact ? 30 : 42),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: compact ? 16 : 32,
            child: const FloatingChip(
              label: 'Top Places',
              leading: Icon(
                Icons.location_on_rounded,
                color: AppColors.orange,
                size: 16,
              ),
            ),
          ),
          Positioned(
            left: compact ? 10 : 28,
            bottom: compact ? 36 : 44,
            child: SizedBox(
              width: compact ? 82 : 136,
              child: AspectRatio(
                aspectRatio: 1,
                child: AppRemoteImage(
                  imageUrl: AppData.heroBottomImage,
                  borderRadius: BorderRadius.circular(compact ? 18 : 26),
                ),
              ),
            ),
          ),
          Positioned(
            right: compact ? 4 : 22,
            bottom: compact ? 26 : 38,
            child: SizedBox(
              width: compact ? 88 : 144,
              child: AspectRatio(
                aspectRatio: 0.78,
                child: AppRemoteImage(
                  imageUrl: AppData.heroLargeImage,
                  borderRadius: BorderRadius.circular(compact ? 22 : 32),
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
          Positioned(
            right: 6,
            top: compact ? 82 : 122,
            child: Container(
              width: compact ? 42 : 54,
              height: compact ? 42 : 54,
              decoration: const BoxDecoration(
                color: AppColors.pink,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          Positioned(
            right: compact ? -4 : 0,
            bottom: compact ? 18 : 36,
            child: Container(
              width: compact ? 38 : 50,
              height: compact ? 38 : 50,
              decoration: const BoxDecoration(
                color: AppColors.orange,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          Positioned(
            top: compact ? 4 : 12,
            right: compact ? 16 : 36,
            child: SizedBox(
              width: compact ? 70 : 120,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.orange.withValues(alpha: 0.38),
                    width: 1.4,
                  ),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 12 : 18,
                    vertical: compact ? 16 : 24,
                  ),
                  child: const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
