import 'package:flutter/material.dart';

import 'phone_mockup.dart';
import 'theme/app_theme.dart';
import 'voice_call_screen.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneMockupScaffold(
      backgroundColor: AppColors.white,
      child: ColoredBox(
        color: AppColors.white,
        child: Stack(
          children: [
            const Positioned(
              left: 0,
              top: 0,
              child: MockStatusBar(tone: StatusBarTone.dark),
            ),
            Positioned(
              left: 24,
              top: 68,
              child: SizedBox(
                width: 243,
                height: 51,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Center(
                          child: SvgAsset(
                            'assets/icons/arrow_left.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                    Text(
                      'My Appointment',
                      style: AppTextStyles.inter(
                        size: 16,
                        weight: FontWeight.w600,
                        height: 1.5,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24,
              top: 143,
              child: SizedBox(
                width: 327,
                height: 329,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: const Image(
                        image: AssetImage(
                          'assets/images/detail_doctor_cover.jpg',
                        ),
                        width: 327,
                        height: 247,
                        fit: BoxFit.cover,
                        alignment: Alignment(0, -0.85),
                      ),
                    ),
                    Container(
                      width: 327,
                      height: 82,
                      padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(16),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0A0F0F0F),
                            blurRadius: 30,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 166,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                              ],
                            ),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              const SvgAsset(
                                'assets/icons/star_detail_small.svg',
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
            Positioned(
              left: 24,
              top: 496,
              child: Row(
                children: const [
                  _MetricCard(
                    iconPath: 'assets/icons/profile_2user.svg',
                    value: '120+',
                    label: 'Patients',
                  ),
                  SizedBox(width: 16),
                  _MetricCard(
                    iconPath: 'assets/icons/trend_up.svg',
                    value: '7+',
                    label: 'Years Exp',
                  ),
                  SizedBox(width: 16),
                  _MetricCard(
                    iconPath: 'assets/icons/star_detail.svg',
                    value: '4.9',
                    label: 'Rating',
                  ),
                  SizedBox(width: 16),
                  _MetricCard(
                    iconPath: 'assets/icons/message_detail.svg',
                    value: '100+',
                    label: 'Reviews',
                  ),
                ],
              ),
            ),
            Positioned(
              left: 24,
              top: 614,
              child: SizedBox(
                width: 327,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Me',
                      style: AppTextStyles.inter(
                        size: 16,
                        weight: FontWeight.w500,
                        height: 1.5,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.inter(
                          size: 12,
                          weight: FontWeight.w300,
                          height: 1.5,
                          color: AppColors.grey,
                        ),
                        children: [
                          const TextSpan(
                            text:
                                'Dr. Carly Angel is the top most immunologists specialist in Crist Hospital in London, UK. ',
                          ),
                          TextSpan(
                            text: 'Read More. . .',
                            style: AppTextStyles.inter(
                              size: 12,
                              weight: FontWeight.w300,
                              height: 1.5,
                              color: AppColors.primary,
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
              top: 706,
              child: PrimaryButton(
                label: 'Voice Call (14.30 - 15.00 PM)',
                leading: const SvgAsset(
                  'assets/icons/call.svg',
                  width: 20,
                  height: 20,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const VoiceCallScreen(),
                    ),
                  );
                },
              ),
            ),
            const Positioned(left: 0, top: 778, child: HomeIndicator()),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.iconPath,
    required this.value,
    required this.label,
  });

  final String iconPath;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 94,
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.lightBlue.withValues(alpha: 0.40),
              shape: BoxShape.circle,
            ),
            child: Center(child: SvgAsset(iconPath, width: 24, height: 24)),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.inter(
              size: 16,
              weight: FontWeight.w500,
              height: 1.5,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.inter(
              size: 12,
              weight: FontWeight.w300,
              height: 1.2,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
