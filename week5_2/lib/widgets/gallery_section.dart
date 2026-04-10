import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class GallerySection extends StatefulWidget {
  const GallerySection({super.key});

  @override
  State<GallerySection> createState() => _GallerySectionState();
}

class _GallerySectionState extends State<GallerySection> {
  int _selectedCat = 0;

  List<ArtWork> get _filtered {
    if (_selectedCat == 0) {
      return AppData.artworks;
    }

    final category = AppData.categories[_selectedCat].name;
    return AppData.artworks
        .where((artwork) => artwork.category == category)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;

    return Container(
      color: AppColors.scaffold,
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 80,
        vertical: 72,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTag('Gallery', color: AppColors.blue),
                  const SizedBox(height: 10),
                  Text(
                    'Featured\nArtworks',
                    style: AppTextStyles.heading(size: 36, color: AppColors.dark),
                  ),
                ],
              ),
              NatureButton(
                label: 'View All',
                outline: true,
                bg: AppColors.green,
                icon: Icons.arrow_forward_rounded,
              ),
            ],
          ),
          const SizedBox(height: 28),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(AppData.categories.length, (index) {
                final category = AppData.categories[index];
                final isActive = _selectedCat == index;

                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedCat = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.green : Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          color: isActive
                              ? AppColors.green
                              : Colors.black.withAlphaValue(0.08),
                        ),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: AppColors.green.withAlphaValue(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        children: [
                          Text(category.emoji, style: const TextStyle(fontSize: 14)),
                          const SizedBox(width: 6),
                          Text(
                            '${category.name} (${category.count})',
                            style: AppTextStyles.subHeading(
                              size: 13,
                              color: isActive ? Colors.white : AppColors.dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 36),
          isNarrow
              ? Column(
                  children: _filtered
                      .map(
                        (artwork) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _ArtCard(artwork: artwork),
                        ),
                      )
                      .toList(),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    mainAxisExtent: 370,
                  ),
                  itemCount: _filtered.length,
                  itemBuilder: (context, index) =>
                      _ArtCard(artwork: _filtered[index]),
                ),
        ],
      ),
    );
  }
}

class _ArtCard extends StatefulWidget {
  final ArtWork artwork;

  const _ArtCard({required this.artwork});

  @override
  State<_ArtCard> createState() => _ArtCardState();
}

class _ArtCardState extends State<_ArtCard> {
  bool _hovered = false;
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final artwork = widget.artwork;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlphaValue(_hovered ? 0.10 : 0.05),
              blurRadius: _hovered ? 36 : 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AppImage(
                  url: artwork.imageUrl,
                  height: 200,
                  width: double.infinity,
                ),
                if (artwork.isFeatured)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        '✨ Featured',
                        style: AppTextStyles.label(
                          size: 10,
                          color: AppColors.brown,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () => setState(() => _liked = !_liked),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlphaValue(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _liked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: _liked ? Colors.red : AppColors.textMuted,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.greenSoft,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          artwork.category,
                          style: AppTextStyles.label(
                            size: 10,
                            color: AppColors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    artwork.title,
                    style: AppTextStyles.subHeading(
                      size: 16,
                      color: AppColors.dark,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    artwork.artist,
                    style: AppTextStyles.body(size: 12),
                    maxLines: 1,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${artwork.price.toStringAsFixed(0)}',
                        style: AppTextStyles.subHeading(
                          size: 18,
                          color: AppColors.green,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.favorite,
                            size: 13,
                            color: AppColors.textMuted,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${artwork.likes}',
                            style: AppTextStyles.body(size: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
