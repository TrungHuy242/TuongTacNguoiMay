import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 600;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 80,
        vertical: 40,
      ),
      child: Wrap(
        spacing: 40,
        runSpacing: 24,
        alignment: WrapAlignment.spaceAround,
        children: AppData.stats
            .map(
              (stat) => Column(
                children: [
                  Text(
                    stat['num']!,
                    style: AppTextStyles.heading(
                      size: 36,
                      color: AppColors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stat['label']!,
                    style: AppTextStyles.body(size: 14),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

class ArtistsSection extends StatelessWidget {
  const ArtistsSection({super.key});

  static const _artists = [
    {
      'name': 'Thảo Chi',
      'role': 'Watercolor Artist',
      'works': '12 works',
      'avatar':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
      'color': AppColors.blue,
    },
    {
      'name': 'Minh Anh',
      'role': 'Landscape Painter',
      'works': '8 works',
      'avatar':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
      'color': AppColors.green,
    },
    {
      'name': 'Hà Linh',
      'role': 'Oil Paint Artist',
      'works': '4 works',
      'avatar':
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=200&q=80',
      'color': AppColors.brown,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;

    return Container(
      color: AppColors.greenSoft,
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 80,
        vertical: 72,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTag('Artists', color: AppColors.brown),
                  const SizedBox(height: 10),
                  Text(
                    'Meet the\nCreators',
                    style: AppTextStyles.heading(
                      size: 36,
                      color: AppColors.brown,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 40),
          isNarrow
              ? Column(
                  children: _artists
                      .map(
                        (artist) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _ArtistCard(data: artist),
                        ),
                      )
                      .toList(),
                )
              : Row(
                  children: _artists
                      .map(
                        (artist) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: _ArtistCard(data: artist),
                          ),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _ArtistCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const _ArtistCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final color = data['color'] as Color;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withAlphaValue(0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 3),
            ),
            child: ClipOval(
              child: AppImage(
                url: data['avatar'] as String,
                width: 80,
                height: 80,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            data['name'] as String,
            style: AppTextStyles.subHeading(size: 17, color: AppColors.dark),
          ),
          const SizedBox(height: 4),
          Text(
            data['role'] as String,
            style: AppTextStyles.body(size: 13),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: color.withAlphaValue(0.12),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              data['works'] as String,
              style: AppTextStyles.label(size: 11, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class CtaSection extends StatelessWidget {
  const CtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 80,
        vertical: 60,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 28 : 64,
        vertical: 56,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.green.withAlphaValue(0.90),
            AppColors.blue.withAlphaValue(0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.green.withAlphaValue(0.30),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text('🌿', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text(
            'Start Your Art Journey',
            textAlign: TextAlign.center,
            style: AppTextStyles.heading(size: 36, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            'Explore hundreds of nature-inspired artworks\ncreated by talented local artists.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body(
              size: 15,
              color: Colors.white.withAlphaValue(0.85),
            ),
          ),
          const SizedBox(height: 32),
          NatureButton(
            label: 'Browse Gallery',
            bg: Colors.white,
            textColor: AppColors.green,
            icon: Icons.collections_outlined,
          ),
        ],
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 24 : 80,
        vertical: 48,
      ),
      child: Column(
        children: [
          isNarrow
              ? const Column(
                  children: [
                    _Brand(),
                    SizedBox(height: 36),
                    _Links(),
                  ],
                )
              : const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 280, child: _Brand()),
                    SizedBox(width: 60),
                    Expanded(child: _Links()),
                  ],
                ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.only(top: 20),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.gray, width: 1)),
            ),
            child: Text(
              '© 2024 NatureArt. Inspired by nature.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body(size: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NatureArt',
          style: AppTextStyles.heading(size: 24, color: AppColors.green),
        ),
        const SizedBox(height: 12),
        Text(
          'A gallery celebrating the beauty of nature through handcrafted paintings by local artists.',
          style: AppTextStyles.body(size: 13),
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            _Dot(AppColors.blue),
            _Dot(AppColors.green),
            _Dot(AppColors.brown),
            _Dot(AppColors.gray),
            _Dot(AppColors.yellow),
          ],
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;

  const _Dot(this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 1.5),
        ),
      ),
    );
  }
}

class _Links extends StatelessWidget {
  const _Links();

  @override
  Widget build(BuildContext context) {
    const columns = [
      {
        'title': 'Gallery',
        'items': ['All Works', 'Watercolor', 'Landscape', 'Oil Paint'],
      },
      {
        'title': 'Artists',
        'items': ['Thảo Chi', 'Minh Anh', 'Hà Linh', 'Join Us'],
      },
      {
        'title': 'Support',
        'items': ['About', 'Contact', 'FAQ', 'Instagram'],
      },
    ];

    return Wrap(
      spacing: 40,
      runSpacing: 32,
      children: columns.map((column) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              column['title']! as String,
              style: AppTextStyles.subHeading(
                size: 14,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 14),
            ...(column['items']! as List<String>).map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(item, style: AppTextStyles.body(size: 13)),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
