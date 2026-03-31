import 'package:flutter/material.dart';

import 'appointment_detail_screen.dart';
import 'phone_mockup.dart';
import 'theme/app_theme.dart';
import 'voice_call_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = const ['All', 'Fever', 'Cough', 'Nauseated'];
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matches(String name, String subtitle, String category) {
    final query = _searchController.text.trim().toLowerCase();
    final passesCategory =
        _selectedCategory == 'All' || _selectedCategory == category;
    if (query.isEmpty) {
      return passesCategory;
    }

    return passesCategory && ('$name $subtitle').toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final topDoctorMatched = _matches(
      'Dr. Jenny Wilson',
      'Neurologist | Vcare Clinic',
      'Nauseated',
    );
    final estherMatched = _matches('Dr. Esther', 'Dentist', 'Fever');
    final warrenMatched = _matches('Dr. Warren', 'Physician', 'Cough');

    return PhoneMockupScaffold(
      backgroundColor: AppColors.white,
      child: ColoredBox(
        color: AppColors.white,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: SizedBox(
                width: 375,
                height: 220,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: ColoredBox(color: AppColors.primary),
                    ),
                    const _HomeTexture(),
                    Positioned(
                      left: 24,
                      top: 68,
                      child: SizedBox(
                        width: 327,
                        height: 51,
                        child: Row(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: const Image(
                                    image: AssetImage(
                                      'assets/images/home_profile_avatar.png',
                                    ),
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Hello, Welcome  🎉',
                                      style: AppTextStyles.inter(
                                        size: 14,
                                        weight: FontWeight.w400,
                                        height: 1.2,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Savannah Nguyen',
                                      style: AppTextStyles.inter(
                                        size: 20,
                                        weight: FontWeight.w600,
                                        height: 1.5,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Spacer(),
                            SizedBox(
                              width: 40,
                              height: 40,
                              child: Stack(
                                children: const [
                                  Positioned(
                                    left: 8,
                                    top: 8,
                                    child: SvgAsset(
                                      'assets/icons/notification_bing.svg',
                                      width: 24,
                                      height: 24,
                                    ),
                                  ),
                                  Positioned(
                                    right: 6,
                                    top: 8.5,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: AppColors.destructive,
                                        shape: BoxShape.circle,
                                      ),
                                      child: SizedBox(width: 8, height: 8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      top: 143,
                      child: Container(
                        width: 327,
                        height: 53,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: AppColors.lightBlue.withValues(alpha: 0.20),
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            const SvgAsset(
                              'assets/icons/search_normal.svg',
                              width: 20,
                              height: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                cursorColor: AppColors.white,
                                style: AppTextStyles.inter(
                                  size: 14,
                                  weight: FontWeight.w400,
                                  height: 1.5,
                                  color: AppColors.white,
                                ),
                                decoration: InputDecoration(
                                  isCollapsed: true,
                                  border: InputBorder.none,
                                  hintText: 'Search Doctor. . .',
                                  hintStyle: AppTextStyles.inter(
                                    size: 14,
                                    weight: FontWeight.w400,
                                    height: 1.5,
                                    color: AppColors.lightBlue.withValues(
                                      alpha: 0.40,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 0,
              top: 0,
              child: MockStatusBar(tone: StatusBarTone.light),
            ),
            Positioned(
              left: 24,
              top: 244,
              child: SizedBox(
                width: 327,
                height: 33,
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = category == _selectedCategory;
                    final emoji = switch (category) {
                      'All' => '🔥 ',
                      'Fever' => '🤒 ',
                      'Cough' => '🤧 ',
                      _ => '🤢 ',
                    };
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = category),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.lightBlue.withValues(alpha: 0.40),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Text(
                            '$emoji$category',
                            style: AppTextStyles.inter(
                              size: 14,
                              weight: isSelected
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                              height: 1.5,
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.grey,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              left: 24,
              top: 301,
              child: _SectionHeader(title: 'Favourite Doctor', onSeeAll: () {}),
            ),
            Positioned(
              left: 24,
              top: 341,
              child: Opacity(
                opacity: estherMatched ? 1 : 0.28,
                child: const _FavouriteDoctorCard(
                  name: 'Dr. Esther',
                  specialty: 'Dentist',
                  rating: '4.5',
                  imagePath: 'assets/images/home_favorite_esther.png',
                  imageWidth: 205,
                  imageHeight: 139,
                  imageLeft: -22,
                ),
              ),
            ),
            Positioned(
              left: 195,
              top: 341,
              child: Opacity(
                opacity: warrenMatched ? 1 : 0.28,
                child: const _FavouriteDoctorCard(
                  name: 'Dr. Warren',
                  specialty: 'Physician',
                  rating: '4.8',
                  imagePath: 'assets/images/home_favorite_warren.png',
                  imageWidth: 206,
                  imageHeight: 139,
                  imageLeft: -50,
                ),
              ),
            ),
            Positioned(
              left: 24,
              top: 558,
              child: _SectionHeader(title: 'Top Doctor', onSeeAll: () {}),
            ),
            Positioned(
              left: 24,
              top: 598,
              child: Opacity(
                opacity: topDoctorMatched ? 1 : 0.28,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AppointmentDetailScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: 327,
                    height: 108,
                    padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x070F0F0F),
                          blurRadius: 30,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: const Image(
                            image: AssetImage(
                              'assets/images/home_top_doctor.jpg',
                            ),
                            width: 92,
                            height: 92,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        SizedBox(
                          width: 195,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Dr. Jenny Wilson',
                                    style: AppTextStyles.inter(
                                      size: 16,
                                      weight: FontWeight.w600,
                                      height: 1.5,
                                      color: AppColors.black,
                                    ),
                                  ),
                                  const Spacer(),
                                  const SvgAsset(
                                    'assets/icons/more.svg',
                                    width: 24,
                                    height: 24,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Neurologist | Vcare Clinic',
                                style: AppTextStyles.inter(
                                  size: 12,
                                  weight: FontWeight.w300,
                                  height: 1.5,
                                  color: AppColors.grey,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const SvgAsset(
                                    'assets/icons/star_regular.svg',
                                    width: 18,
                                    height: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  RichText(
                                    text: TextSpan(
                                      style: AppTextStyles.inter(
                                        size: 12,
                                        weight: FontWeight.w500,
                                        height: 1.5,
                                        color: AppColors.black,
                                      ),
                                      children: [
                                        const TextSpan(text: '5.0 '),
                                        TextSpan(
                                          text: '(332 reviews)',
                                          style: AppTextStyles.inter(
                                            size: 10,
                                            weight: FontWeight.w400,
                                            height: 1.5,
                                            color: AppColors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 722,
              child: Container(
                width: 375,
                height: 90,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: const Alignment(0.50, 0.06),
                    end: const Alignment(0.50, 1.28),
                    colors: [
                      AppColors.white,
                      AppColors.white.withValues(alpha: 0.90),
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x23979796),
                      blurRadius: 30,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SvgAsset(
                        'assets/icons/nav_home.svg',
                        width: 32,
                        height: 32,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const AppointmentDetailScreen(),
                            ),
                          );
                        },
                        child: const SvgAsset(
                          'assets/icons/nav_calendar.svg',
                          width: 32,
                          height: 32,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const VoiceCallScreen(),
                            ),
                          );
                        },
                        child: const SvgAsset(
                          'assets/icons/nav_message.svg',
                          width: 32,
                          height: 32,
                        ),
                      ),
                      const SvgAsset(
                        'assets/icons/nav_profile.svg',
                        width: 32,
                        height: 32,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(left: 0, top: 778, child: HomeIndicator()),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onSeeAll});

  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 327,
      child: Row(
        children: [
          SizedBox(
            width: 193,
            child: Text(
              title,
              style: AppTextStyles.inter(
                size: 16,
                weight: FontWeight.w500,
                height: 1.5,
                color: AppColors.black,
              ),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              'See all',
              style: AppTextStyles.inter(
                size: 12,
                weight: FontWeight.w400,
                height: 1.67,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FavouriteDoctorCard extends StatelessWidget {
  const _FavouriteDoctorCard({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.imagePath,
    required this.imageWidth,
    required this.imageHeight,
    required this.imageLeft,
  });

  final String name;
  final String specialty;
  final String rating;
  final String imagePath;
  final double imageWidth;
  final double imageHeight;
  final double imageLeft;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 156,
      height: 193,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              width: 156,
              height: 134,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: imageLeft,
                    top: 0,
                    child: Image.asset(
                      imagePath,
                      width: imageWidth,
                      height: imageHeight,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 156,
            height: 59,
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x070F0F0F),
                  blurRadius: 30,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 81,
                      child: Text(
                        name,
                        style: AppTextStyles.inter(
                          size: 14,
                          weight: FontWeight.w500,
                          height: 1.5,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const SvgAsset(
                      'assets/icons/star_small.svg',
                      width: 16,
                      height: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: AppTextStyles.inter(
                        size: 10,
                        weight: FontWeight.w500,
                        height: 1.5,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  specialty,
                  style: AppTextStyles.inter(
                    size: 12,
                    weight: FontWeight.w300,
                    height: 1.2,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeTexture extends StatelessWidget {
  const _HomeTexture();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        _HomeBeam(left: 120.02, top: -148.47, width: 470.16, height: 50.33),
        _HomeBeam(left: -11.51, top: -182, width: 495.37, height: 50.33),
      ],
    );
  }
}

class _HomeBeam extends StatelessWidget {
  const _HomeBeam({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final double left;
  final double top;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Opacity(
        opacity: 0.8,
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..rotateZ(2.24)
            ..setEntry(0, 1, -0.04),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.09, 0.46),
                radius: 84.2,
                colors: [
                  AppColors.white.withValues(alpha: 0.10),
                  AppColors.white.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
