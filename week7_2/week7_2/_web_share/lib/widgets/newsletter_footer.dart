import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class NewsletterSection extends StatelessWidget {
  const NewsletterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned(
            right: 18,
            bottom: 12,
            child: const DecorativeDots(
              rows: 5,
              columns: 5,
              color: AppColors.orange,
            ),
          ),
          SectionShell(
            color: Colors.white,
            top: 18,
            bottom: 30,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.sizeOf(context).width < 640 ? 18 : 40,
                vertical: MediaQuery.sizeOf(context).width < 640 ? 28 : 52,
              ),
              decoration: BoxDecoration(
                color: AppColors.yellowSoft,
                borderRadius: BorderRadius.circular(30),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxWidth < 560;

                  return Column(
                    children: [
                      const SectionEyebrow(
                        'SUBSCRIBE TO OUR NEWSLETTER',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      SectionHeading(
                        'Prepare yourself & let\'s explore the beauty of the world',
                        textAlign: TextAlign.center,
                        size: compact ? 24 : 42,
                      ),
                      SizedBox(height: compact ? 24 : 34),
                      compact
                          ? const Column(
                              children: [
                                _NewsletterInput(),
                                SizedBox(height: 12),
                                _SubscribeButton(),
                              ],
                            )
                          : const Row(
                              children: [
                                Expanded(child: _NewsletterInput()),
                                SizedBox(width: 14),
                                _SubscribeButton(),
                              ],
                            ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsletterInput extends StatelessWidget {
  const _NewsletterInput();

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      borderRadius: BorderRadius.circular(22),
      child: Row(
        children: [
          const Icon(
            Icons.mail_outline_rounded,
            color: AppColors.muted,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Your Email',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: AppColors.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: const TextStyle(
                color: AppColors.dark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubscribeButton extends StatelessWidget {
  const _SubscribeButton();

  @override
  Widget build(BuildContext context) {
    return AppPillButton(
      label: 'Subscribe',
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.sizeOf(context).width < 640 ? 24 : 30,
        vertical: 18,
      ),
      fontSize: 15,
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SectionShell(
        color: Colors.white,
        top: 18,
        bottom: 36,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final rowLayout = constraints.maxWidth >= 700;
            final compact = constraints.maxWidth < 820;

            if (!rowLayout) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FooterBrand(dense: true),
                  SizedBox(height: 24),
                  _FooterGroups(dense: true),
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: compact ? 3 : 4,
                  child: _FooterBrand(dense: compact),
                ),
                SizedBox(width: compact ? 18 : 40),
                Expanded(
                  flex: compact ? 7 : 6,
                  child: _FooterGroups(dense: compact),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FooterBrand extends StatelessWidget {
  final bool dense;

  const _FooterBrand({this.dense = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppLogo(compact: true),
        SizedBox(height: dense ? 14 : 18),
        AppBodyText(
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC.',
          size: dense ? 11 : 14,
        ),
        SizedBox(height: dense ? 14 : 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _SocialButton(icon: Icons.language_rounded),
            _SocialButton(icon: Icons.facebook_rounded),
            _SocialButton(icon: Icons.camera_alt_outlined),
            _SocialButton(icon: Icons.play_arrow_rounded),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;

  const _SocialButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.lavenderSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Icon(icon, size: 18, color: AppColors.dark),
    );
  }
}

class _FooterGroups extends StatelessWidget {
  final bool dense;

  const _FooterGroups({this.dense = false});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (dense) {
          return Wrap(
            spacing: 18,
            runSpacing: 18,
            children: AppData.footerGroups
                .map(
                  (group) => SizedBox(
                    width: constraints.maxWidth < 360 ? constraints.maxWidth : 150,
                    child: _FooterGroupColumn(group: group, dense: true),
                  ),
                )
                .toList(),
          );
        }

        return Wrap(
          spacing: 28,
          runSpacing: 18,
          children: AppData.footerGroups
              .map(
                (group) => SizedBox(
                  width: constraints.maxWidth < 720 ? 160 : 170,
                  child: _FooterGroupColumn(group: group),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _FooterGroupColumn extends StatelessWidget {
  final FooterGroup group;
  final bool dense;

  const _FooterGroupColumn({
    required this.group,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: dense ? 10 : 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            group.title,
            style: TextStyle(
              color: AppColors.dark,
              fontSize: dense ? 12 : 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: dense ? 10 : 14),
          ...group.items.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: dense ? 6 : 10),
              child: Text(
                item,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: dense ? 10 : 14,
                  fontWeight: FontWeight.w500,
                  height: 1.45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
