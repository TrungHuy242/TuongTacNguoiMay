import 'package:flutter/material.dart';

class Page8 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 402,
        height: 874,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: Colors.black),
        child: Stack(
          children: [
            // Hộp trắng mờ
            Positioned(
              left: 47,
              top: 208,
              child: Container(
                width: 285,
                height: 152,
                decoration: ShapeDecoration(
                  color: Colors.white.withValues(alpha: 0.70),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            // Tên
            Positioned(
              left: 72,
              top: 224,
              child: Text(
                'Van Hien',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            // Mô tả
            Positioned(
              left: 73,
              top: 267,
              child: Text(
                'Bay gio kem muoi',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // Ảnh oval
            Positioned(
              left: 276,
              top: 158,
              child: ClipOval(
                child: Image.asset(
                  'assets/img/Ellipse6.png',
                  width: 111,
                  height: 99,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}