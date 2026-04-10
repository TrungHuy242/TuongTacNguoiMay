import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'page6.dart';

class Page5 extends StatelessWidget {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Page6()),
          );
        },
        child: Container(
          width: 402,
          height: 874,
          color: Colors.white,
          child: Stack(
            children: [
              // Title
              Positioned(
                top: 44,
                left: 44,
                child: Text(
                  'Create your profile',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    fontSize: 24,
                  ),
                ),
              ),

              // Subtitle
              Positioned(
                top: 100,
                left: 44,
                child: SizedBox(
                  width: 291,
                  child: Text(
                    'In order to create your account, please fill out the following details',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),

              // Label Username
              Positioned(
                top: 255,
                left: 44,
                child: Text(
                  'Username',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),

              // Input Username
              Positioned(
                top: 243,
                left: 145,
                child: Container(
                  width: 191,
                  height: 45,
                  child: TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),

              // Label Password
              Positioned(
                top: 336,
                left: 44,
                child: Text(
                  'Password',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),

              // Input Password
              Positioned(
                top: 324,
                left: 145,
                child: Container(
                  width: 191,
                  height: 45,
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),

              // Button Submit
              Positioned(
                top: 398,
                left: 272,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Page6()),
                    );
                  },
                  child: Container(
                    width: 63,
                    height: 63,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8CC152),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 39.44,
                        height: 29.76,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 9,
                              left: 1,
                              child: Container(
                                width: 19,
                                height: 12,
                                color: Colors.white,
                              ),
                            ),
                            Positioned(
                              top: 2,
                              left: 17,
                              child: SvgPicture.asset(
                                'assets/icons/Polygon 2.svg',
                                width: 22,
                                height: 26,
                              ),
                            ),
                          ],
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