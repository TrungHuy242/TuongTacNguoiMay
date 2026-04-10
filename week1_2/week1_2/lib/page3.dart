import 'package:flutter/material.dart';
import 'page4.dart';

class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

class _Page3State extends State<Page3> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1A099),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            // Hình trang trí - div
            Positioned(
              left: -50,
              top: 0,
              child: Container(
                width: 164,
                height: 166,
                decoration: const BoxDecoration(
                  color: Color(0x6BB66060),
                  borderRadius: BorderRadius.all(Radius.elliptical(82, 83)),
                ),
              ),
            ),

            // Hình trang trí - ellipse
            Positioned(
              left: -21,
              top: -50,
              child: Container(
                width: 177,
                height: 151,
                decoration: const BoxDecoration(
                  color: Color(0xBDC73232),
                  borderRadius: BorderRadius.all(Radius.elliptical(88.5, 75.5)),
                ),
              ),
            ),

            // Thời gian "4:56"
            const Positioned(
              left: 44,
              top: 23,
              child: Text(
                '4:56',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),

            // Icon Status bar
            Positioned(
              left: 298,
              top: 20,
              child: Image.asset(
                'assets/img/Group1.png',
                width: 79,
                height: 25,
                fit: BoxFit.cover,
              ),
            ),

            // Logo
            Positioned(
              left: 0,
              right: 0,
              top: 215,
              child: Center(
                child: Image.asset(
                  'assets/img/logo-dhktdn-1501.png',
                  width: 156,
                  height: 158,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Nội dung form đăng nhập
            Positioned(
              top: 132,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // Tiêu đề "Đăng nhập"
                  const Text(
                    'Đăng nhập',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Mô tả
                  const Text(
                    'Hãy điền đầy đủ thông tin ở bên dưới',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 217),

                  // Ô nhập Email
                  Container(
                    width: 307,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9),
                      borderRadius: BorderRadius.circular(150),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 27),
                    alignment: Alignment.centerLeft,
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Nhập email',
                        hintStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF766767),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 39),

                  // Ô nhập Mật khẩu
                  Container(
                    width: 307,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9),
                      borderRadius: BorderRadius.circular(150),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 27),
                    alignment: Alignment.centerLeft,
                    child: TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        hintText: 'Nhập mật khẩu',
                        hintStyle: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF766767),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                            Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const Page4()),
);
                          },
                          child: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFF766767),
                            size: 20,
                          ),
                        ),
                      ),
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 89),

                  // Nút Đăng nhập
                  GestureDetector(
                    onTap: () {
                      debugPrint('Email: ${_emailController.text}');
                      debugPrint('Password: ${_passwordController.text}');
                      // TODO: Xử lý đăng nhập
                    },
                    child: Container(
                      width: 325,
                      height: 60,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Color(0xFFCD4040),
                      ),
                      child: const Text(
                        'Đăng nhập',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Chưa có tài khoản? Đăng ký
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Chưa có tài khoản?',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          // TODO: Chuyển sang trang Đăng ký
                          debugPrint('Chuyển sang trang Đăng ký');
                        },
                        child: const Text(
                          'Đăng ký',
                          style: TextStyle(
                            fontFamily: 'Inria Serif',
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFB00C0C),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}