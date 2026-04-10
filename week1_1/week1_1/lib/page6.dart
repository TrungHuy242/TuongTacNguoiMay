import 'package:flutter/material.dart';
import 'page7.dart';

class Page6 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Page7()),
          );
        },
        child: Container(
          width: 402,
          height: 874,
          color: Colors.white,
          child: Stack(
            children: [
              // Ảnh nền
              Positioned(
                top: 0,
                left: 0,
                child: Image.asset(
                  'assets/img/image 1.png',
                  width: 402,
                  height: 874,
                  fit: BoxFit.cover,
                ),
              ),

              // Hộp trắng mờ
              Positioned(
                top: 226,
                left: 50,
                child: Container(
                  width: 284,
                  height: 191,
                  decoration: BoxDecoration(
                    color: const Color(0xB2FFFFFF),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              // Tiêu đề
              Positioned(
                top: 252,
                left: 72,
                child: SizedBox(
                  width: 240,
                  child: Text(
                    'Requiring your permission',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              // Nội dung
              Positioned(
                top: 291,
                left: 71,
                child: SizedBox(
                  width: 241,
                  child: Text(
                    'Do you want to allow this app to send you notifications?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),

              // Nút No
              Positioned(
                top: 368,
                left: 79,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Page7()),
                    );
                  },
                  child: Container(
                    width: 97,
                    height: 29,
                    color: const Color(0xFFD9D9D9),
                    child: Center(
                      child: Text(
                        'No',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Nút Yes
              Positioned(
                top: 368,
                left: 212,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Page7()),
                    );
                  },
                  child: Container(
                    width: 97,
                    height: 29,
                    color: const Color(0xFF487BE3),
                    child: Center(
                      child: Text(
                        'Yes',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 14,
                        ),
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