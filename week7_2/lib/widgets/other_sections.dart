import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class TravelPointSection extends StatelessWidget {
  const TravelPointSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned(
            left: 18,
            bottom: 30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SectionShell(
            color: Colors.white,
            top: 32,
            bottom: 52,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final sideBySide = constraints.maxWidth >= 560;
                final compact = constraints.maxWidth < 900;

                if (!sideBySide) {
                  return Column(
                    children: const [
                      _TravelPointVisual(compact: true),
                      SizedBox(height: 24),
                      _TravelPointContent(compact: true),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: compact ? 10 : 11,
                      child: _TravelPointVisual(compact: compact),
                    ),
                    SizedBox(width: compact ? 18 : 48),
                    Expanded(
                      flex: compact ? 11 : 10,
                      child: _TravelPointContent(compact: compact),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TravelPointVisual extends StatelessWidget {
  final bool compact;

  const _TravelPointVisual({required this.compact});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: compact ? 0.86 : 0.94,
      child: Padding(
        padding: EdgeInsets.only(right: compact ? 4 : 18),
        child: Image.asset(
          AppData.travelPointImage,
          fit: BoxFit.contain,
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}

class _TravelPointContent extends StatelessWidget {
  final bool compact;

  const _TravelPointContent({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionEyebrow('TRAVEL POINT'),
        const SizedBox(height: 12),
        SectionHeading(
          'We helping you find your dream location',
          size: compact ? 24 : 42,
        ),
        SizedBox(height: compact ? 12 : 18),
        AppBodyText(
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC.',
          size: compact ? 13 : 16,
        ),
        SizedBox(height: compact ? 18 : 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = compact ? 10.0 : 16.0;
            final itemWidth =
                (constraints.maxWidth - spacing) / 2;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: AppData.travelFacts
                  .map(
                    (fact) => SizedBox(
                      width: itemWidth,
                      child: SurfaceCard(
                        padding: EdgeInsets.symmetric(
                          horizontal: compact ? 12 : 18,
                          vertical: compact ? 14 : 22,
                        ),
                        borderRadius:
                            BorderRadius.circular(compact ? 18 : 24),
                        child: Column(
                          children: [
                            Text(
                              fact.value,
                              style: TextStyle(
                                color: AppColors.orange,
                                fontSize: compact ? 22 : 30,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              fact.label,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.dark,
                                fontSize: compact ? 11 : 14,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: SectionShell(
        color: AppColors.background,
        top: 34,
        bottom: 54,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final rowLayout = constraints.maxWidth >= 620;
            final compact = constraints.maxWidth < 900;

            if (!rowLayout) {
              return Column(
                children: const [
                  _FeatureContent(compact: true),
                  SizedBox(height: 28),
                  _FeatureVisual(compact: true),
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: compact ? 12 : 11,
                  child: _FeatureContent(compact: compact),
                ),
                SizedBox(width: compact ? 18 : 52),
                Expanded(
                  flex: compact ? 10 : 9,
                  child: _FeatureVisual(compact: compact),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FeatureContent extends StatelessWidget {
  final bool compact;

  const _FeatureContent({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionEyebrow('KEY FEATURES'),
        const SizedBox(height: 12),
        SectionHeading(
          'We offer best services',
          size: compact ? 24 : 42,
        ),
        SizedBox(height: compact ? 12 : 18),
        AppBodyText(
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC.',
          size: compact ? 13 : 16,
        ),
        SizedBox(height: compact ? 20 : 30),
        Column(
          children: AppData.features
              .map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: SurfaceCard(
                    padding: EdgeInsets.all(compact ? 14 : 18),
                    borderRadius: BorderRadius.circular(compact ? 18 : 24),
                    child: Row(
                      children: [
                        Container(
                          width: compact ? 48 : 62,
                          height: compact ? 48 : 62,
                          decoration: BoxDecoration(
                            color: feature.accent,
                            borderRadius:
                                BorderRadius.circular(compact ? 16 : 20),
                          ),
                          child: Icon(
                            feature.icon,
                            color: Colors.white,
                            size: compact ? 22 : 28,
                          ),
                        ),
                        SizedBox(width: compact ? 12 : 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                feature.title,
                                style: TextStyle(
                                  color: AppColors.dark,
                                  fontSize: compact ? 14 : 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                feature.subtitle,
                                style: TextStyle(
                                  color: AppColors.muted,
                                  fontSize: compact ? 11 : 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _FeatureVisual extends StatelessWidget {
  final bool compact;

  const _FeatureVisual({required this.compact});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: compact ? 0.86 : 0.82,
      child: Image.asset(
        AppData.featureCollageImage,
        fit: BoxFit.contain,
        alignment: Alignment.center,
      ),
    );
  }
}

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({super.key});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  final PageController _controller = PageController();
  int _index = 0;

  void _move(int direction) {
    final next = (_index + direction).clamp(0, AppData.testimonials.length - 1);
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: MediaQuery.sizeOf(context).width < 640 ? 180 : 250,
              decoration: const BoxDecoration(
                color: AppColors.lavenderSoft,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(220),
                  topRight: Radius.circular(220),
                ),
              ),
            ),
          ),
          Positioned(
            left: -90,
            bottom: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                color: AppColors.roseSoft,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: -110,
            bottom: -110,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: AppColors.lavenderSoft,
                shape: BoxShape.circle,
              ),
            ),
          ),
          SectionShell(
            color: Colors.white,
            top: 34,
            bottom: 58,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 640;

                return Column(
                  children: [
                    const SectionEyebrow('TESTIMONIALS', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    SectionHeading(
                      'Trust our clients',
                      textAlign: TextAlign.center,
                      size: compact ? 24 : 40,
                    ),
                    const SizedBox(height: 30),
                    compact
                        ? Column(
                            children: [
                              _TestimonialViewport(
                                controller: _controller,
                                compact: compact,
                                onChanged: (value) => setState(() => _index = value),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppCircleIconButton(
                                    icon: Icons.arrow_back_rounded,
                                    size: 42,
                                    onTap: () => _move(-1),
                                  ),
                                  const SizedBox(width: 16),
                                  SimplePageDots(
                                    count: AppData.testimonials.length,
                                    index: _index,
                                  ),
                                  const SizedBox(width: 16),
                                  AppCircleIconButton(
                                    icon: Icons.arrow_forward_rounded,
                                    size: 42,
                                    backgroundColor: AppColors.purple,
                                    iconColor: Colors.white,
                                    outlined: false,
                                    onTap: () => _move(1),
                                  ),
                                ],
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              AppCircleIconButton(
                                icon: Icons.arrow_back_rounded,
                                size: 56,
                                onTap: () => _move(-1),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: _TestimonialViewport(
                                  controller: _controller,
                                  compact: compact,
                                  onChanged: (value) => setState(() => _index = value),
                                ),
                              ),
                              const SizedBox(width: 20),
                              AppCircleIconButton(
                                icon: Icons.arrow_forward_rounded,
                                size: 56,
                                backgroundColor: AppColors.purple,
                                iconColor: Colors.white,
                                outlined: false,
                                onTap: () => _move(1),
                              ),
                            ],
                          ),
                    if (!compact) ...[
                      const SizedBox(height: 22),
                      SimplePageDots(
                        count: AppData.testimonials.length,
                        index: _index,
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialViewport extends StatelessWidget {
  final PageController controller;
  final bool compact;
  final ValueChanged<int> onChanged;

  const _TestimonialViewport({
    required this.controller,
    required this.compact,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final tiny = width < 260;
        final small = width < 320;
        final height = compact
            ? (tiny ? 500.0 : (small ? 430.0 : 360.0))
            : 400.0;

        return SizedBox(
          height: height,
          child: PageView.builder(
            controller: controller,
            itemCount: AppData.testimonials.length,
            onPageChanged: onChanged,
            itemBuilder: (context, index) {
              final testimonial = AppData.testimonials[index];

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: tiny ? 74 : (compact ? 84 : 116),
                    height: tiny ? 74 : (compact ? 84 : 116),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.faint),
                    ),
                    child: AppRemoteImage(
                      imageUrl: testimonial.avatarUrl,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  SizedBox(height: tiny ? 12 : (compact ? 16 : 22)),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: testimonial.name,
                          style: TextStyle(
                            color: AppColors.orange,
                            fontSize: tiny ? 16 : (compact ? 18 : 24),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        TextSpan(
                          text: ' / ${testimonial.role}',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: tiny ? 12 : (compact ? 14 : 18),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: tiny ? 8 : (compact ? 10 : 14)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (item) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Icon(
                          Icons.star_rounded,
                          color: AppColors.yellow,
                          size: tiny ? 18 : 22,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: tiny ? 10 : (compact ? 14 : 18)),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: compact ? 280 : 680),
                    child: Text(
                      testimonial.quote,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: tiny ? 12 : (compact ? 13 : 18),
                        fontWeight: FontWeight.w500,
                        height: 1.7,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
