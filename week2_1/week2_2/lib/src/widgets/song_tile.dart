import 'package:flutter/material.dart';

import '../data/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'artwork_image.dart';

class SongTile extends StatelessWidget {
  final Song song;
  final VoidCallback? onTap;
  final double artSize;

  const SongTile({
    super.key,
    required this.song,
    this.onTap,
    this.artSize = 54,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            children: [
              SizedBox(
                width: artSize,
                height: artSize,
                child: ArtworkImage(
                  imagePath: song.imagePath,
                  borderRadius: BorderRadius.circular(8),
                  overlay: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withAlpha(10),
                      Colors.transparent,
                      Colors.black.withAlpha(72),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(song.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.text(
                            color: AppColors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            height: 1.2)),
                    const SizedBox(height: 3),
                    Text(song.artist,
                        style: AppTextStyles.text(
                            color: AppColors.lavender, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Row(mainAxisSize: MainAxisSize.min, children: [
                _dot(),
                const SizedBox(width: 3),
                _dot(),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot() => Container(
      width: 4.5,
      height: 4.5,
      decoration: BoxDecoration(
          color: AppColors.lavender.withAlpha(153), shape: BoxShape.circle));
}
