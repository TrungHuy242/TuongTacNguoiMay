import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/artwork_image.dart';
import 'player_screen.dart';
import 'playlist_screen.dart';

class BrowseScreen extends StatefulWidget {
  static const routeName = '/browse';

  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  int _tab = 0;
  static const _tabs = ['Recommendation', 'Popular', 'New music'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF7B07F3),
              Color(0xFFA72BFF),
              Color(0xFFBE52FF),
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
                  final horizontalPadding = compact ? 12.0 : 14.0;
                  final titleSize = compact ? 42.0 : 48.0;
                  final playlistCardWidth = compact ? 94.0 : 102.0;
                  final playlistRowHeight = compact ? 158.0 : 168.0;

                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 430),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                            horizontalPadding, 10, horizontalPadding, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding:
                                        EdgeInsets.only(top: compact ? 14 : 18),
                                    child: Text(
                                      'Browse',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.text(
                                        color: AppColors.white,
                                        fontSize: titleSize,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -1.3,
                                        height: 0.95,
                                      ),
                                    ),
                                  ),
                                ),
                                _CircleAction(
                                  icon: Icons.search_rounded,
                                  size: compact ? 48 : 52,
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    PlaylistScreen.routeName,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: compact ? 18 : 22),
                            SizedBox(
                              height: playlistRowHeight,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                physics: const BouncingScrollPhysics(),
                                itemCount: kPlaylists.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(width: compact ? 14 : 18),
                                itemBuilder: (context, index) =>
                                    _PlaylistPreviewCard(
                                  playlist: kPlaylists[index],
                                  width: playlistCardWidth,
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    PlaylistScreen.routeName,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: compact ? 16 : 20),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: List.generate(_tabs.length, (index) {
                                  final active = _tab == index;
                                  return GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () => setState(() => _tab = index),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        right: index == _tabs.length - 1
                                            ? 0
                                            : (compact ? 16 : 20),
                                        bottom: 6,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _tabs[index],
                                            style: AppTextStyles.text(
                                              color: active
                                                  ? AppColors.white
                                                  : Colors.white.withAlpha(192),
                                              fontSize: compact ? 15 : 16,
                                              fontWeight: active
                                                  ? FontWeight.w600
                                                  : FontWeight.w500,
                                              letterSpacing: -0.2,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 220),
                                            curve: Curves.easeOut,
                                            height: 2.5,
                                            width: active
                                                ? _tabs[index].length *
                                                    (compact ? 6.7 : 7.3)
                                                : 0,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: ListView.separated(
                                padding: const EdgeInsets.only(bottom: 18),
                                physics: const BouncingScrollPhysics(),
                                itemCount: kSongs.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (context, index) =>
                                    _BrowseSongTile(
                                  song: kSongs[index],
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
          left: -90,
          top: 80,
          child: _GlowCircle(
            size: 220,
            color: Colors.white.withAlpha(24),
          ),
        ),
        Positioned(
          right: -70,
          top: 0,
          child: _GlowCircle(
            size: 210,
            color: const Color(0xFFFFB8FF).withAlpha(34),
          ),
        ),
        Positioned(
          right: -120,
          bottom: -50,
          child: _GlowCircle(
            size: 260,
            color: const Color(0xFF6800D8).withAlpha(115),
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
            blurRadius: size * 0.45,
            spreadRadius: size * 0.08,
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;

  const _CircleAction({
    required this.icon,
    required this.onTap,
    this.size = 52,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(42),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white.withAlpha(185),
          size: size * 0.5,
        ),
      ),
    );
  }
}

class _PlaylistPreviewCard extends StatelessWidget {
  final Playlist playlist;
  final VoidCallback onTap;
  final double width;

  const _PlaylistPreviewCard({
    required this.playlist,
    required this.onTap,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: SizedBox(
                  width: width,
                  child: _PlaylistArtwork(
                    playlist: playlist,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              playlist.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.text(
                color: AppColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              playlist.genre,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.text(
                color: Colors.white.withAlpha(205),
                fontSize: 12.5,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaylistArtwork extends StatelessWidget {
  final Playlist playlist;

  const _PlaylistArtwork({
    required this.playlist,
  });

  @override
  Widget build(BuildContext context) {
    return ArtworkImage(
      imagePath: playlist.imagePath,
      borderRadius: BorderRadius.circular(22),
      overlay: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.black.withAlpha(18),
          Colors.transparent,
          Colors.black.withAlpha(96),
        ],
      ),
    );
  }
}

class _BrowseSongTile extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;

  const _BrowseSongTile({
    required this.song,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Row(
          children: [
            _SongArtwork(song: song, size: 60),
            const SizedBox(width: 14),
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
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    song.artist,
                    style: AppTextStyles.text(
                      color: Colors.white.withAlpha(198),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _TrailingDot(),
                SizedBox(width: 5),
                _TrailingDot(),
              ],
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
      borderRadius: BorderRadius.circular(size * 0.28),
      child: SizedBox(
        width: size,
        height: size,
        child: ArtworkImage(
          imagePath: song.imagePath,
          borderRadius: BorderRadius.circular(size * 0.28),
          overlay: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withAlpha(12),
              Colors.transparent,
              Colors.black.withAlpha(88),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrailingDot extends StatelessWidget {
  const _TrailingDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 5,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(214),
        shape: BoxShape.circle,
      ),
    );
  }
}
