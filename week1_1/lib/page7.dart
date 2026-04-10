import 'package:flutter/material.dart';
import 'page8.dart';

class Page7 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Page8()),
          );
        },
        child: Container(
          width: 402,
          height: 874,
          color: Colors.white,
          child: Stack(
            children: [
              Positioned(
                left: 77,
                top: 234,
                child: Image.asset(
                  'assets/img/Ellipse6.png',
                  width: 228,
                  height: 222,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}