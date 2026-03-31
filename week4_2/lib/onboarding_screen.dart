import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'phone_mockup.dart';
import 'theme/app_theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneMockupScaffold(
      backgroundColor: AppColors.primary,
      child: ColoredBox(
        color: AppColors.white,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: SizedBox(
                width: 375,
                height: 554,
                child: Stack(
                  children: const [
                    Positioned.fill(
                      child: ColoredBox(color: AppColors.primary),
                    ),
                    _OnboardingTexture(),
                    Positioned(
                      left: 40,
                      top: 68,
                      child: ClipRect(
                        child: SizedBox(
                          width: 295,
                          height: 458,
                          child: Stack(
                            children: [
                              Positioned(
                                left: -272,
                                top: 0,
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/onboarding_doctor.png',
                                  ),
                                  width: 759,
                                  height: 458,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ],
                          ),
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
              left: 0,
              top: 486,
              child: Container(
                width: 375,
                height: 326,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 50,
                      top: 32,
                      child: SizedBox(
                        width: 275,
                        child: Text(
                          'More Comfortable Chat\nWith the Doctor',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.inter(
                            size: 24,
                            weight: FontWeight.w600,
                            height: 1.33,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 32,
                      top: 104,
                      child: SizedBox(
                        width: 311,
                        child: Text(
                          'Book an appointment with doctor. Chat with\ndoctor via appointment letter and get\nconsultationt.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.inter(
                            size: 14,
                            weight: FontWeight.w300,
                            height: 1.43,
                            color: AppColors.grey,
                          ),
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 163.5,
                      top: 188,
                      child: SizedBox(
                        width: 48,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _SliderDot(color: AppColors.neutralLight),
                            SizedBox(width: 4),
                            _SliderDot(color: AppColors.lightBlue),
                            SizedBox(width: 4),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(4),
                                ),
                              ),
                              child: SizedBox(width: 24, height: 8),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      top: 220,
                      child: PrimaryButton(
                        label: 'Get Started',
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) => const HomeScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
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

class _SliderDot extends StatelessWidget {
  const _SliderDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: const SizedBox(width: 8, height: 8),
    );
  }
}

class _OnboardingTexture extends StatelessWidget {
  const _OnboardingTexture();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        _TextureBeam(
          left: -156,
          top: -131,
          width: 619.71,
          height: 63.81,
          angle: 2.49,
        ),
        _TextureBeam(
          left: -13,
          top: 177,
          width: 619.71,
          height: 63.81,
          angle: 2.49,
        ),
        _TextureBeam(
          left: -79,
          top: -23,
          width: 694.21,
          height: 63.81,
          angle: 2.49,
        ),
      ],
    );
  }
}

class _TextureBeam extends StatelessWidget {
  const _TextureBeam({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.angle,
  });

  final double left;
  final double top;
  final double width;
  final double height;
  final double angle;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Opacity(
        opacity: 0.8,
        child: Transform.rotate(
          angle: angle,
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
