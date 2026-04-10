import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/artwork_image.dart';
import 'player_screen.dart';

class PlaylistScreen extends StatelessWidget {
  static const routeName = '/playlist';

  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final all = [...kSongs, ...kSongs, kSongs[0], kSongs[1]];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6510D5),
              Color(0xFF9122F5),
              Color(0xFFA93CFF),
            ],
          ),
        ),
        child: Stack(
          children: [
            const _PurpleBackdrop(),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final contentWidth =
                      constraints.maxWidth > 430 ? 430.0 : constraints.maxWidth;
                  final compact = contentWidth < 360;

                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 430),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              compact ? 12 : 14,
                              8,
                              compact ? 12 : 14,
                              0,
                            ),
                            child: _HeroHeader(
                              playlist: kPlaylists.first,
                              compact: compact,
                              height: compact ? 154 : 166,
                              onBack: () => Navigator.pop(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              compact ? 14 : 18,
                              compact ? 12 : 14,
                              compact ? 14 : 18,
                              4,
                            ),
                            child: InkWell(
                              onTap: () {},
                              borderRadius: BorderRadius.circular(20),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.shuffle_rounded,
                                    color: AppColors.white,
                                    size: compact ? 18 : 20,
                                  ),
                                  SizedBox(width: compact ? 10 : 12),
                                  Text(
                                    'Shuffle',
                                    style: AppTextStyles.text(
                                      color: Colors.white.withAlpha(235),
                                      fontSize: compact ? 14 : 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                compact ? 14 : 18,
                                8,
                                compact ? 14 : 18,
                                18,
                              ),
                              physics: const BouncingScrollPhysics(),
                              itemCount: all.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) =>
                                  _PlaylistSongTile(
                                song: all[index],
                                compact: compact,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  PlayerScreen.routeName,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PurpleBackdrop extends StatelessWidget {
  const _PurpleBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: -100,
          top: 180,
          child: _GlowCircle(
            size: 260,
            color: Colors.white.withAlpha(18),
          ),
        ),
        Positioned(
          right: -120,
          bottom: -40,
          child: _GlowCircle(
            size: 280,
            color: const Color(0xFF6500DA).withAlpha(115),
          ),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowCircle({
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: size * 0.46,
            spreadRadius: size * 0.08,
          ),
        ],
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  final Playlist playlist;
  final VoidCallback onBack;
  final bool compact;
  final double height;

  const _HeroHeader({
    required this.playlist,
    required this.onBack,
    required this.compact,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(58),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned.fill(
              child: ArtworkImage(
                imagePath: playlist.imagePath,
                borderRadius: BorderRadius.circular(28),
                overlay: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(10),
                    Colors.black.withAlpha(36),
                    Colors.black.withAlpha(196),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withAlpha(42),
                      Colors.black.withAlpha(178),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 18,
              left: 18,
              right: 18,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: onBack,
                    borderRadius: BorderRadius.circular(18),
                    child: const SizedBox(
                      width: 34,
                      height: 34,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: AppColors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const Row(
                    children: [
                      _SmallDot(),
                      SizedBox(width: 4),
                      _SmallDot(),
                      SizedBox(width: 4),
                      _SmallDot(),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    playlist.title,
                    style: AppTextStyles.text(
                      color: AppColors.white,
                      fontSize: compact ? 22 : 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        _MetaText(text: playlist.genre, compact: compact),
                        const _MetaDot(),
                        _MetaText(text: '240 songs', compact: compact),
                        const _MetaDot(),
                        _MetaText(text: '32 hrs', compact: compact),
                      ],
                    ),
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

class _SmallDot extends StatelessWidget {
  const _SmallDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 5,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(218),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _MetaText extends StatelessWidget {
  final String text;
  final bool compact;

  const _MetaText({
    required this.text,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.text(
        color: Colors.white.withAlpha(212),
        fontSize: compact ? 11.5 : 12.5,
      ),
    );
  }
}

class _MetaDot extends StatelessWidget {
  const _MetaDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(155),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _PlaylistSongTile extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;
  final bool compact;

  const _PlaylistSongTile({
    required this.song,
    required this.onTap,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            _SongArtwork(song: song, size: compact ? 52 : 56),
            SizedBox(width: compact ? 12 : 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.text(
                      color: AppColors.white,
                      fontSize: compact ? 13.5 : 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    song.artist,
                    style: AppTextStyles.text(
                      color: Colors.white.withAlpha(198),
                      fontSize: compact ? 12 : 13,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: compact ? 8 : 12),
            Icon(
              Icons.more_horiz_rounded,
              color: Colors.white,
              size: compact ? 20 : 22,
            ),
          ],
        ),
      ),
    );
  }
}

class _SongArtwork extends StatelessWidget {
  final Song song;
  final double size;

  const _SongArtwork({
    required this.song,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: size,
        height: size,
        child: ArtworkImage(
          imagePath: song.imagePath,
          borderRadius: BorderRadius.circular(18),
          overlay: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withAlpha(12),
              Colors.transparent,
              Colors.black.withAlpha(94),
            ],
          ),
        ),
      ),
    );
  }
}
