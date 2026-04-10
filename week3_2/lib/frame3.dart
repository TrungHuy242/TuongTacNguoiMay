import 'package:flutter/material.dart';
import 'logo_badge.dart';

class Frame3 extends StatelessWidget {
  const Frame3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2b2b2b),
      body: Stack(
        children: [
          // Shadow đậm
          Align(
            alignment: const Alignment(0, 0.15),
            child: Container(
              width: 120,
              height: 22,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.9),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.8),
                    blurRadius: 28,
                    spreadRadius: 8,
                  ),
                ],
              ),
            ),
          ),
          // Logo đúng giữa
          const Align(alignment: Alignment.center, child: LogoBadge(size: 56)),
        ],
      ),
    );
  }
}
