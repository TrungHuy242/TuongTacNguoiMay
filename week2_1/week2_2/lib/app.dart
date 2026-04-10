import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'src/screens/browse_screen.dart';
import 'src/screens/player_screen.dart';
import 'src/screens/playlist_screen.dart';
import 'src/theme/app_colors.dart';
import 'src/theme/app_text_styles.dart';

class MusicApp extends StatelessWidget {
  const MusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: AppColors.scaffold,
        textTheme: AppTextStyles.theme(
          Theme.of(context).textTheme,
        ),
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
      ),
      builder: (context, child) => _AppViewport(child: child),
      initialRoute: BrowseScreen.routeName,
      routes: {
        BrowseScreen.routeName: (_) => const BrowseScreen(),
        PlaylistScreen.routeName: (_) => const PlaylistScreen(),
        PlayerScreen.routeName: (_) => const PlayerScreen(),
      },
    );
  }
}

class _AppViewport extends StatelessWidget {
  final Widget? child;

  const _AppViewport({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final page = child ?? const SizedBox.shrink();
    final media = MediaQuery.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final framed = constraints.maxWidth >= 460;

        if (!framed) {
          return SizedBox.expand(
            child: ColoredBox(
              color: AppColors.scaffold,
              child: page,
            ),
          );
        }

        const frameWidth = 430.0;
        final frameHeight = math.min(
          920.0,
          math.max(0.0, constraints.maxHeight - 32),
        );

        return SizedBox.expand(
          child: ColoredBox(
            color: AppColors.scaffold,
            child: Center(
              child: Container(
                width: frameWidth,
                height: frameHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(36),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(76),
                      blurRadius: 32,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(36),
                  child: MediaQuery(
                    data: media.copyWith(
                      size: Size(frameWidth, frameHeight),
                    ),
                    child: page,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
