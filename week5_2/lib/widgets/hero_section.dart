import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.07), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isNarrow = width < 900;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F9EC), Color(0xFFE8F4FD), Colors.white],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -60,
            top: -60,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: AppColors.blue.withAlphaValue(0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.green.withAlphaValue(0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 24 : 80,
              vertical: isNarrow ? 40 : 64,
            ),
            child: isNarrow
                ? Column(
                    children: [
                      _buildText(),
                      const SizedBox(height: 40),
                      _buildVisual(),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: _buildText()),
                      const SizedBox(width: 56),
                      Expanded(flex: 5, child: _buildVisual()),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildText() {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTag('🌿 Nature Art Gallery', color: AppColors.green),
            const SizedBox(height: 20),
            Text(
              'Where Nature\nMeets Art',
              style: AppTextStyles.heading(size: 52, color: AppColors.green),
            ),
            const SizedBox(height: 6),
            Text(
              'Sub heading',
              style: AppTextStyles.subHeading(size: 18, color: AppColors.dark),
            ),
            const SizedBox(height: 16),
            Text(
              'Discover handcrafted watercolor and oil paintings\ninspired by the beauty of the natural world.',
              style: AppTextStyles.body(size: 15),
            ),
            const SizedBox(height: 36),
            const _ColorPaletteRow(),
            const SizedBox(height: 36),
            Row(
              children: [
                NatureButton(
                  label: 'Explore Gallery',
                  bg: AppColors.green,
                  icon: Icons.collections_outlined,
                ),
                const SizedBox(width: 16),
                NatureButton(
                  label: 'Meet Artists',
                  outline: true,
                  bg: AppColors.green,
                  icon: Icons.brush_outlined,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisual() {
    return FadeTransition(
      opacity: _fade,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brown.withAlphaValue(0.18),
                  blurRadius: 48,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const AppImage(
                url: AppData.featuredPaintingAsset,
                height: 520,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const Positioned(
            top: 20,
            left: -16,
            child: NatureBadge(
              text: 'By Thảo Chi',
              color: AppColors.brown,
              icon: Icons.brush_rounded,
            ),
          ),
          const Positioned(
            bottom: 20,
            right: -16,
            child: NatureBadge(
              text: '🦋 Watercolor',
              color: AppColors.blue,
              delay: 1.5,
            ),
          ),
          const Positioned(
            top: 20,
            right: -16,
            child: NatureBadge(
              text: '248 Likes',
              color: AppColors.yellow,
              icon: Icons.favorite_rounded,
              delay: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorPaletteRow extends StatelessWidget {
  const _ColorPaletteRow();

  @override
  Widget build(BuildContext context) {
    const swatches = [
      AppColors.blue,
      AppColors.green,
      AppColors.brown,
      AppColors.gray,
      AppColors.yellow,
    ];

    return Row(
      children: [
        Text('Palette', style: AppTextStyles.label(size: 11)),
        const SizedBox(width: 10),
        ...swatches.map(
          (color) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: color.withAlphaValue(0.4),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
