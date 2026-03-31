import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import 'phone_mockup.dart';
import 'theme/app_theme.dart';

class VoiceCallScreen extends StatefulWidget {
  const VoiceCallScreen({super.key});

  @override
  State<VoiceCallScreen> createState() => _VoiceCallScreenState();
}

class _VoiceCallScreenState extends State<VoiceCallScreen> {
  Timer? _timer;
  int _remainingSeconds = 19 * 60;
  bool _speakerOn = true;
  bool _microphoneOn = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
        return;
      }

      setState(() {
        _remainingSeconds -= 1;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timeLabel {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes : $seconds Minute';
  }

  @override
  Widget build(BuildContext context) {
    return PhoneMockupScaffold(
      backgroundColor: AppColors.black,
      child: Stack(
        children: [
          Positioned.fill(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 12.5, sigmaY: 12.5),
              child: const Image(
                image: AssetImage('assets/images/call_background.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Positioned.fill(
            child: ColoredBox(color: AppColors.darkOverlay),
          ),
          const Positioned(
            left: 0,
            top: 0,
            child: MockStatusBar(tone: StatusBarTone.light),
          ),
          Positioned(
            left: 229,
            top: 76,
            child: Container(
              height: 26,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.lightBlue.withValues(alpha: 0.40),
                borderRadius: BorderRadius.circular(56),
              ),
              child: Row(
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.destructive,
                      shape: BoxShape.circle,
                    ),
                    child: SizedBox(width: 8, height: 8),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _timeLabel,
                    style: AppTextStyles.inter(
                      size: 12,
                      weight: FontWeight.w500,
                      height: 1.5,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 116,
            top: 339,
            child: SizedBox(
              width: 144,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(96),
                    child: const Image(
                      image: AssetImage('assets/images/call_background.jpg'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 144,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Dr. Carly Angel',
                        maxLines: 1,
                        softWrap: false,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.inter(
                          size: 20,
                          weight: FontWeight.w600,
                          height: 1.5,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 114,
            top: 648,
            child: Text(
              'Audio Recording is Active',
              style: AppTextStyles.inter(
                size: 12,
                weight: FontWeight.w500,
                height: 1.5,
                color: AppColors.white,
              ),
            ),
          ),
          Positioned(
            left: 96,
            top: 706,
            child: Row(
              children: [
                _RoundCallButton(
                  size: 40,
                  backgroundColor: AppColors.lightBlue.withValues(
                    alpha: _speakerOn ? 0.40 : 0.20,
                  ),
                  assetPath: 'assets/icons/volume_high.svg',
                  iconSize: 16,
                  onTap: () => setState(() => _speakerOn = !_speakerOn),
                ),
                const SizedBox(width: 24),
                _RoundCallButton(
                  size: 56,
                  backgroundColor: AppColors.destructive,
                  assetPath: 'assets/icons/call_end.svg',
                  iconSize: 24,
                  onTap: () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: 24),
                _RoundCallButton(
                  size: 40,
                  backgroundColor: AppColors.lightBlue.withValues(
                    alpha: _microphoneOn ? 0.40 : 0.20,
                  ),
                  assetPath: 'assets/icons/microphone_2.svg',
                  iconSize: 16,
                  onTap: () => setState(() => _microphoneOn = !_microphoneOn),
                ),
              ],
            ),
          ),
          const Positioned(left: 0, top: 778, child: HomeIndicator()),
        ],
      ),
    );
  }
}

class _RoundCallButton extends StatelessWidget {
  const _RoundCallButton({
    required this.size,
    required this.backgroundColor,
    required this.assetPath,
    required this.iconSize,
    required this.onTap,
  });

  final double size;
  final Color backgroundColor;
  final String assetPath;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgAsset(assetPath, width: iconSize, height: iconSize),
        ),
      ),
    );
  }
}
