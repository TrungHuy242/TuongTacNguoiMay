import 'package:flutter/material.dart';
import 'logo_badge.dart';

class Frame5 extends StatelessWidget {
  const Frame5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2b2b2b),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [
            LogoBadge(size: 56),
            SizedBox(width: 14),
            Text(
              'COMPANY NAME',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
