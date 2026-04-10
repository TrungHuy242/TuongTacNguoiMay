import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ColorSwatch extends StatelessWidget {
  final Color color;
  final String label;

  const ColorSwatch({
    super.key,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: color.withAlphaValue(0.4),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(label, style: AppTextStyles.body(size: 13)),
      ],
    );
  }
}

class SectionTag extends StatelessWidget {
  final String text;
  final Color? color;

  const SectionTag(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: (color ?? AppColors.green).withAlphaValue(0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTextStyles.label(
          size: 11,
          color: color ?? AppColors.green,
        ),
      ),
    );
  }
}

class AppImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const AppImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final image = url.startsWith('http://') || url.startsWith('https://')
        ? Image.network(
            url,
            width: width,
            height: height,
            fit: fit,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }

              return Container(
                width: width,
                height: height,
                color: AppColors.gray,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.green,
                    strokeWidth: 2,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => Container(
              width: width,
              height: height,
              color: AppColors.gray,
              child: const Icon(
                Icons.broken_image_outlined,
                color: AppColors.textMuted,
              ),
            ),
          )
        : Image.asset(
            url,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) => Container(
              width: width,
              height: height,
              color: AppColors.gray,
              child: const Icon(
                Icons.broken_image_outlined,
                color: AppColors.textMuted,
              ),
            ),
          );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }

    return image;
  }
}

class NatureButton extends StatelessWidget {
  final String label;
  final Color? bg;
  final Color? textColor;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool outline;

  const NatureButton({
    super.key,
    required this.label,
    this.bg,
    this.textColor,
    this.onTap,
    this.icon,
    this.outline = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = bg ?? AppColors.green;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          color: outline ? Colors.transparent : bgColor,
          borderRadius: BorderRadius.circular(100),
          border: outline ? Border.all(color: bgColor, width: 1.5) : null,
          boxShadow: outline
              ? null
              : [
                  BoxShadow(
                    color: bgColor.withAlphaValue(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: outline ? bgColor : (textColor ?? Colors.white),
              ),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: AppTextStyles.subHeading(
                size: 14,
                color: outline ? bgColor : (textColor ?? Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NatureBadge extends StatefulWidget {
  final String text;
  final Color? color;
  final IconData? icon;
  final double delay;

  const NatureBadge({
    super.key,
    required this.text,
    this.color,
    this.icon,
    this.delay = 0,
  });

  @override
  State<NatureBadge> createState() => _NatureBadgeState();
}

class _NatureBadgeState extends State<NatureBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = widget.color ?? AppColors.green;

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _anim.value),
          child: child,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlphaValue(0.10),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null)
              Icon(widget.icon, size: 14, color: badgeColor)
            else
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                ),
              ),
            const SizedBox(width: 8),
            Text(
              widget.text,
              style: AppTextStyles.subHeading(
                size: 12,
                color: AppColors.dark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
