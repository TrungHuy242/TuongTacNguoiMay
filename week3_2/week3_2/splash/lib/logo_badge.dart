import 'package:flutter/material.dart';

class LogoBadge extends StatelessWidget {
  final double size;
  const LogoBadge({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF3dd668),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3dd668).withOpacity(0.35),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.bolt,
          color: const Color(0xFF1a1a1a),
          size: size * 0.52,
        ),
      ),
    );
  }
}
