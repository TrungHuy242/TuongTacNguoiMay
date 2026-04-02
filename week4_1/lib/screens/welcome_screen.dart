import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onSkip,
    required this.onGo,
  });

  final VoidCallback onSkip;
  final VoidCallback onGo;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFD9DADF),
      child: AspectRatio(
        aspectRatio: 428 / 926,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/welcome_hero.png',
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 44,
              right: 43,
              child: _CornerButton(
                label: 'Skip',
                color: const Color(0xFFED95AB),
                textColor: const Color(0xFF232323),
                onTap: onSkip,
              ),
            ),
            const Positioned(
              left: 22,
              top: 577,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick, Fresh &\nDelicious Bakery',
                    style: TextStyle(
                      color: Color(0xFF232323),
                      fontSize: 36,
                      height: 1.15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Made by hand, from scratch\nwith love',
                    style: TextStyle(
                      color: Color(0xFF5F5F5F),
                      fontSize: 14,
                      height: 1.15,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 23,
              top: 744,
              child: _CornerButton(
                label: 'Go',
                color: const Color(0xFFEC9E49),
                textColor: Colors.white,
                onTap: onGo,
              ),
            ),
            Positioned(
              left: 22,
              right: 164,
              bottom: 22,
              child: Row(
                children: const [
                  _IndicatorBar(color: Color(0xFFEC9E49)),
                  SizedBox(width: 17),
                  _IndicatorBar(color: Color(0xFFEC9E49)),
                  SizedBox(width: 17),
                  _IndicatorBar(color: Color(0xFFB3B3B3)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CornerButton extends StatelessWidget {
  const _CornerButton({
    required this.label,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x3F000000),
              blurRadius: 10,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}

class _IndicatorBar extends StatelessWidget {
  const _IndicatorBar({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68,
      height: 4,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
