import 'package:flutter/material.dart';

class ArtworkImage extends StatelessWidget {
  final String imagePath;
  final BorderRadius borderRadius;
  final BoxFit fit;
  final Alignment alignment;
  final Gradient? overlay;
  final Widget? child;
  final Color fallbackColor;

  const ArtworkImage({
    super.key,
    required this.imagePath,
    required this.borderRadius,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.overlay,
    this.child,
    this.fallbackColor = const Color(0xFF20103B),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: fallbackColor),
          Image.asset(
            imagePath,
            fit: fit,
            alignment: alignment,
            errorBuilder: (_, __, ___) => ColoredBox(color: fallbackColor),
          ),
          if (overlay != null)
            DecoratedBox(
              decoration: BoxDecoration(gradient: overlay),
            ),
          if (child != null) child!,
        ],
      ),
    );
  }
}
