import 'package:flutter/material.dart';

import '../theme/app_thheme.dart';

const double appMaxContentWidth = 1160;

double pageHorizontalPadding(double width) {
  if (width >= 1280) {
    return 12;
  }
  if (width >= 900) {
    return 24;
  }
  if (width >= 600) {
    return 20;
  }
  return 16;
}

bool isMobileWidth(double width) => width < 640;

bool isTinyWidth(double width) => width < 380;

class SectionShell extends StatelessWidget {
  final Widget child;
  final Color color;
  final double top;
  final double bottom;

  const SectionShell({
    super.key,
    required this.child,
    this.color = Colors.transparent,
    this.top = 48,
    this.bottom = 48,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      width: double.infinity,
      color: color,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: appMaxContentWidth),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              pageHorizontalPadding(width),
              top,
              pageHorizontalPadding(width),
              bottom,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class AppLogo extends StatelessWidget {
  final bool compact;
  final bool showText;

  const AppLogo({
    super.key,
    this.compact = false,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = compact ? 34.0 : 42.0;
    final textSize = compact ? 20.0 : 24.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.orange, AppColors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(iconSize * 0.36),
            boxShadow: const [
              BoxShadow(
                color: Color(0x19F85E9F),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.travel_explore_rounded,
            color: Colors.white,
            size: 22,
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 12),
          Text(
            'Travlog',
            style: TextStyle(
              fontSize: textSize,
              fontWeight: FontWeight.w900,
              color: AppColors.dark,
              letterSpacing: -0.4,
            ),
          ),
        ],
      ],
    );
  }
}

class SectionEyebrow extends StatelessWidget {
  final String text;
  final TextAlign textAlign;

  const SectionEyebrow(
    this.text, {
    super.key,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: const TextStyle(
        color: AppColors.pink,
        fontSize: 13,
        fontWeight: FontWeight.w800,
        letterSpacing: 3.6,
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final double size;

  const SectionHeading(
    this.text, {
    super.key,
    this.textAlign = TextAlign.left,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        color: AppColors.dark,
        fontSize: size,
        fontWeight: FontWeight.w900,
        height: 1.12,
        letterSpacing: -0.8,
      ),
    );
  }
}

class AppBodyText extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final double size;
  final Color color;
  final int? maxLines;

  const AppBodyText(
    this.text, {
    super.key,
    this.textAlign = TextAlign.left,
    this.size = 16,
    this.color = AppColors.muted,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines == null ? TextOverflow.visible : TextOverflow.ellipsis,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w500,
        height: 1.65,
      ),
    );
  }
}

class AppPillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool outlined;
  final Widget? leading;
  final EdgeInsetsGeometry padding;
  final double fontSize;

  const AppPillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.backgroundColor = AppColors.purple,
    this.foregroundColor = Colors.white,
    this.outlined = false,
    this.leading,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = outlined ? AppColors.faint : Colors.transparent;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: Ink(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: borderColor),
            boxShadow: outlined
                ? null
                : [
                    BoxShadow(
                      color: backgroundColor.withValues(alpha: 0.22),
                      blurRadius: 24,
                      offset: const Offset(0, 14),
                    ),
                  ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: 10),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: foregroundColor,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppCircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final bool outlined;

  const AppCircleIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.backgroundColor = AppColors.white,
    this.iconColor = AppColors.dark,
    this.size = 50,
    this.outlined = true,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(size),
        child: Ink(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
            border: outlined ? Border.all(color: AppColors.faint) : null,
          ),
          child: Icon(icon, color: iconColor, size: size * 0.42),
        ),
      ),
    );
  }
}

class SurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final bool highlighted;

  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: borderRadius,
        border: Border.all(color: AppColors.faint),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: highlighted ? 0.10 : 0.05,
            ),
            blurRadius: highlighted ? 46 : 22,
            offset: Offset(0, highlighted ? 20 : 12),
          ),
        ],
      ),
      child: child,
    );
  }
}

class AppRemoteImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final BoxFit fit;
  final Alignment alignment;

  const AppRemoteImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final isNetwork =
        imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.lavenderSoft,
        borderRadius: borderRadius,
      ),
      child: isNetwork
          ? Image.network(
              imageUrl,
              fit: fit,
              alignment: alignment,
              filterQuality: FilterQuality.high,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.gray,
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }

                return const Center(
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: AppColors.purple,
                    ),
                  ),
                );
              },
            )
          : Image.asset(
              imageUrl,
              fit: fit,
              alignment: alignment,
              filterQuality: FilterQuality.high,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.gray,
                  ),
                );
              },
            ),
    );
  }
}

class FloatingChip extends StatelessWidget {
  final String label;
  final Widget? leading;
  final EdgeInsetsGeometry padding;

  const FloatingChip({
    super.key,
    required this.label,
    this.leading,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 10),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.dark,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DecorativeDots extends StatelessWidget {
  final int rows;
  final int columns;
  final Color color;
  final double dotSize;
  final double gap;

  const DecorativeDots({
    super.key,
    this.rows = 4,
    this.columns = 4,
    this.color = AppColors.orange,
    this.dotSize = 4,
    this.gap = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        rows,
        (row) => Padding(
          padding: EdgeInsets.only(bottom: row == rows - 1 ? 0 : gap),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              columns,
              (column) => Padding(
                padding: EdgeInsets.only(
                  right: column == columns - 1 ? 0 : gap,
                ),
                child: Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SimplePageDots extends StatelessWidget {
  final int count;
  final int index;

  const SimplePageDots({
    super.key,
    required this.count,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        count,
        (item) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: item == index ? 24 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: item == index ? AppColors.pink : AppColors.faint,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }
}
