import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class DesignSystemSection extends StatelessWidget {
  const DesignSystemSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 1000;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 56,
        vertical: isNarrow ? 32 : 40,
      ),
      child: isNarrow ? const _MobileLayout() : const _DesktopLayout(),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PaletteStrip(),
        SizedBox(width: 56),
        Expanded(
          flex: 3,
          child: Padding(
            padding: EdgeInsets.only(top: 32),
            child: _TypographyShowcase(),
          ),
        ),
        SizedBox(width: 48),
        Expanded(
          flex: 4,
          child: Align(
            alignment: Alignment.topRight,
            child: _PaintingPreview(),
          ),
        ),
      ],
    );
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TypographyShowcase(),
        SizedBox(height: 28),
        Center(child: _PaintingPreview()),
        SizedBox(height: 28),
        _PaletteStrip(isCompact: true),
      ],
    );
  }
}

class _PaletteStrip extends StatelessWidget {
  final bool isCompact;

  const _PaletteStrip({this.isCompact = false});

  static const _colors = [
    AppColors.blue,
    AppColors.green,
    AppColors.brown,
    AppColors.gray,
    AppColors.yellow,
  ];

  @override
  Widget build(BuildContext context) {
    final tileSize = isCompact ? 74.0 : 108.0;
    final spacing = isCompact ? 12.0 : 18.0;

    if (isCompact) {
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: _colors
            .map(
              (color) => _PaletteTile(
                color: color,
                size: tileSize,
              ),
            )
            .toList(),
      );
    }

    return Column(
      children: _colors
          .map(
            (color) => Padding(
              padding: EdgeInsets.only(bottom: spacing),
              child: _PaletteTile(
                color: color,
                size: tileSize,
              ),
            ),
          )
          .toList(),
    );
  }
}

class _PaletteTile extends StatelessWidget {
  final Color color;
  final double size;

  const _PaletteTile({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _TypographyShowcase extends StatelessWidget {
  const _TypographyShowcase();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Heading',
          style: AppTextStyles.heading(size: 52, color: AppColors.green),
        ),
        const SizedBox(height: 8),
        Text(
          'Sub heading',
          style: AppTextStyles.subHeading(size: 22, color: AppColors.dark),
        ),
      ],
    );
  }
}

class _PaintingPreview extends StatelessWidget {
  const _PaintingPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 440),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.blue.withAlphaValue(0.35)),
        boxShadow: [
          BoxShadow(
            color: AppColors.dark.withAlphaValue(0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: const AspectRatio(
        aspectRatio: 639 / 907,
        child: AppImage(
          url: AppData.featuredPaintingAsset,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
