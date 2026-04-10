import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/artwork_image.dart';

class PlayerScreen extends StatefulWidget {
  static const routeName = '/player';

  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  double _progress = 0.335;
  bool _playing = true;
  bool _shuffle = false;
  bool _repeat = false;
  int _currentIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.52);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String get _elapsed {
    final seconds = (_progress * 195).round();
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF7E0EF3),
              Color(0xFFA62DFF),
              Color(0xFFBE51FF),
            ],
          ),
        ),
        child: Stack(
          children: [
            const _PlayerBackdrop(),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final contentWidth =
                      constraints.maxWidth > 430 ? 430.0 : constraints.maxWidth;
                  final compactWidth = contentWidth < 360;
                  final compactHeight = constraints.maxHeight < 760;
                  final horizontalPadding = compactWidth ? 14.0 : 18.0;
                  final pageHeight = compactHeight ? 188.0 : 212.0;
                  final activeCardSize = compactHeight ? 154.0 : 168.0;
                  final sideCardWidth = compactWidth ? 64.0 : 74.0;
                  final sideCardHeight = compactHeight ? 122.0 : 136.0;

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 430),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            10,
                            horizontalPadding,
                            compactHeight ? 14 : 18,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () => Navigator.pop(context),
                                    borderRadius: BorderRadius.circular(20),
                                    child: SizedBox(
                                      width: compactWidth ? 36 : 40,
                                      height: compactWidth ? 36 : 40,
                                      child: Icon(
                                        Icons.arrow_back_ios_new_rounded,
                                        color: AppColors.white,
                                        size: compactWidth ? 22 : 24,
                                      ),
                                    ),
                                  ),
                                  _MenuButton(size: compactWidth ? 42 : 46),
                                ],
                              ),
                              SizedBox(height: compactHeight ? 22 : 40),
                              SizedBox(
                                height: pageHeight,
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: kSongs.length,
                                  onPageChanged: (index) =>
                                      setState(() => _currentIndex = index),
                                  itemBuilder: (context, index) {
                                    final active = index == _currentIndex;
                                    return AnimatedPadding(
                                      duration:
                                          const Duration(milliseconds: 280),
                                      curve: Curves.easeOutCubic,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: compactWidth ? 2 : 4,
                                        vertical: active
                                            ? 0
                                            : (compactHeight ? 18 : 22),
                                      ),
                                      child: Center(
                                        child: active
                                            ? _ActiveAlbumCard(
                                                song: kSongs[index],
                                                size: activeCardSize,
                                              )
                                            : _SideAlbumCard(
                                                song: kSongs[index],
                                                width: sideCardWidth,
                                                height: sideCardHeight,
                                              ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(height: compactHeight ? 20 : 28),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: compactWidth ? 8 : 18,
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      kSongs[_currentIndex].title,
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.text(
                                        color: AppColors.white,
                                        fontSize: compactWidth ? 17 : 18,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      kSongs[_currentIndex].artist,
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.text(
                                        color: Colors.white.withAlpha(205),
                                        fontSize: compactWidth ? 13 : 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: compactHeight ? 26 : 42),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: compactWidth ? 8 : 18,
                                ),
                                child: Column(
                                  children: [
                                    SliderTheme(
                                      data: SliderTheme.of(context).copyWith(
                                        trackHeight: 3.5,
                                        thumbShape: const RoundSliderThumbShape(
                                          enabledThumbRadius: 7,
                                        ),
                                        overlayShape:
                                            const RoundSliderOverlayShape(
                                          overlayRadius: 16,
                                        ),
                                        activeTrackColor: AppColors.white,
                                        inactiveTrackColor:
                                            Colors.white.withAlpha(78),
                                        thumbColor: AppColors.white,
                                        overlayColor:
                                            Colors.white.withAlpha(32),
                                      ),
                                      child: Slider(
                                        value: _progress,
                                        onChanged: (value) =>
                                            setState(() => _progress = value),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            _elapsed,
                                            style: AppTextStyles.text(
                                              color:
                                                  Colors.white.withAlpha(192),
                                              fontSize: 12,
                                            ),
                                          ),
                                          Text(
                                            '3:15',
                                            style: AppTextStyles.text(
                                              color:
                                                  Colors.white.withAlpha(192),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: compactHeight ? 22 : 30),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _ControlButton(
                                      icon: Icons.shuffle_rounded,
                                      color: _shuffle
                                          ? AppColors.white
                                          : Colors.white.withAlpha(205),
                                      size: compactWidth ? 20 : 22,
                                      onTap: () =>
                                          setState(() => _shuffle = !_shuffle),
                                    ),
                                    _ControlButton(
                                      icon: Icons.skip_previous_rounded,
                                      color: AppColors.white,
                                      size: compactWidth ? 30 : 33,
                                      onTap: () {
                                        if (_currentIndex > 0) {
                                          _pageController.previousPage(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeInOut,
                                          );
                                        }
                                      },
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          setState(() => _playing = !_playing),
                                      child: Container(
                                        width: compactWidth ? 58 : 64,
                                        height: compactWidth ? 58 : 64,
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.white.withAlpha(58),
                                              blurRadius: 20,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          _playing
                                              ? Icons.pause_rounded
                                              : Icons.play_arrow_rounded,
                                          color: const Color(0xFF7B1ED0),
                                          size: compactWidth ? 30 : 34,
                                        ),
                                      ),
                                    ),
                                    _ControlButton(
                                      icon: Icons.skip_next_rounded,
                                      color: AppColors.white,
                                      size: compactWidth ? 30 : 33,
                                      onTap: () {
                                        if (_currentIndex < kSongs.length - 1) {
                                          _pageController.nextPage(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeInOut,
                                          );
                                        }
                                      },
                                    ),
                                    _ControlButton(
                                      icon: Icons.repeat_rounded,
                                      color: _repeat
                                          ? AppColors.white
                                          : Colors.white.withAlpha(205),
                                      size: compactWidth ? 20 : 22,
                                      onTap: () =>
                                          setState(() => _repeat = !_repeat),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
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

class _PlayerBackdrop extends StatelessWidget {
  const _PlayerBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: -120,
          top: 140,
          child: _GlowCircle(
            size: 260,
            color: Colors.white.withAlpha(20),
          ),
        ),
        Positioned(
          right: -110,
          top: -10,
          child: _GlowCircle(
            size: 220,
            color: const Color(0xFFFFB5FF).withAlpha(36),
          ),
        ),
        Positioned(
          right: -90,
          bottom: -80,
          child: _GlowCircle(
            size: 260,
            color: const Color(0xFF6500DA).withAlpha(110),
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

class _MenuButton extends StatelessWidget {
  final double size;

  const _MenuButton({
    this.size = 46,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(40),
        shape: BoxShape.circle,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _MenuDot(),
          SizedBox(width: 3),
          _MenuDot(),
          SizedBox(width: 3),
          _MenuDot(),
        ],
      ),
    );
  }
}

class _MenuDot extends StatelessWidget {
  const _MenuDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(222),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _ActiveAlbumCard extends StatelessWidget {
  final Song song;
  final double size;

  const _ActiveAlbumCard({
    required this.song,
    this.size = 168,
  });

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.2;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(58),
            blurRadius: 24,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Positioned.fill(
              child: ArtworkImage(
                imagePath: song.imagePath,
                borderRadius: BorderRadius.circular(radius),
                overlay: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(12),
                    Colors.transparent,
                    Colors.black.withAlpha(124),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: Text(
                song.title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.text(
                  color: Colors.white.withAlpha(150),
                  fontSize: size * 0.06,
                  letterSpacing: 0.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideAlbumCard extends StatelessWidget {
  final Song song;
  final double width;
  final double height;

  const _SideAlbumCard({
    required this.song,
    this.width = 74,
    this.height = 136,
  });

  @override
  Widget build(BuildContext context) {
    final radius = width * 0.4;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(235),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 10,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Positioned.fill(
              child: ArtworkImage(
                imagePath: song.imagePath,
                borderRadius: BorderRadius.circular(radius),
                overlay: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(8),
                    Colors.transparent,
                    Colors.black.withAlpha(88),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.size = 22,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: size + 20,
        height: size + 20,
        child: Center(
          child: Icon(
            icon,
            color: color,
            size: size,
          ),
        ),
      ),
    );
  }
}
