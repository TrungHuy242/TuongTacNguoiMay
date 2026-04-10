import 'package:flutter/material.dart';
import 'logo_badge.dart';

class Frame2 extends StatelessWidget {
  const Frame2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2b2b2b),
      body: Stack(
        children: [
          // Shadow mờ bên dưới
          Align(
            alignment: const Alignment(0, 0.15),
            child: Container(
              width: 120,
              height: 22,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
          ),
          // Logo phía trên (đang rơi xuống)
          const Align(
            alignment: Alignment(0, -0.45),
            child: LogoBadge(size: 56),
          ),
        ],
      ),
    );
  }
}
