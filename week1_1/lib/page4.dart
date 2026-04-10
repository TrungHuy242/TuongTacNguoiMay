import 'package:flutter/material.dart';
import 'page5.dart';

class Page4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 402,
        height: 874,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: Colors.white),
        child: Stack(
          children: [
            Positioned(
              left: 119,
              top: 359,
              child: Text(
                'Bubbly',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 48,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              left: 71,
              top: 452,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Page5()),
                  );
                },
                child: Container(
                  width: 259,
                  height: 66,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF4A90E2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(39),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 142,
              top: 456,
              child: IgnorePointer(
                child: Text(
                  'Start',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 283,
              top: 753,
              child: Container(
                width: 184,
                height: 184,
                decoration: ShapeDecoration(
                  color: const Color(0x6067BBDF),
                  shape: OvalBorder(),
                ),
              ),
            ),
            Positioned(
              left: 201,
              top: 816,
              child: Container(
                width: 184,
                height: 184,
                decoration: ShapeDecoration(
                  color: const Color(0xB567BBDF),
                  shape: OvalBorder(),
                ),
              ),
            ),
            Positioned(
              left: 57,
              top: -91,
              child: Container(
                width: 175,
                height: 181,
                decoration: ShapeDecoration(
                  color: const Color(0x4F67BBDF),
                  shape: OvalBorder(),
                ),
              ),
            ),
            Positioned(
              left: -31,
              top: -38,
              child: Container(
                width: 175,
                height: 181,
                decoration: ShapeDecoration(
                  color: const Color(0xDD67BBDF),
                  shape: OvalBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}