import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'page4.dart';

class Page3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Page4()),
          );
        },
        child: Container(
          width: 402,
          height: 874,
          color: Colors.white,
          child: Stack(
            children: [
              Positioned(
                left: 70,
                top: 266,
                child: Container(
                  width: 254,
                  height: 254,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8CC152),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SizedBox(
                      width: 159,
                      height: 120,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 35,
                            left: 0,
                            child: Container(
                              width: 77,
                              height: 49,
                              color: Colors.white,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 69,
                            child: SvgPicture.asset(
                              'assets/icons/Polygon 2.svg',
                              width: 90,
                              height: 104,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}