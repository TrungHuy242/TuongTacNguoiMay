import 'package:flutter/material.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng điền đầy đủ thông tin!'),
          backgroundColor: Color(0xFFCD4040),
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mật khẩu xác nhận không khớp!'),
          backgroundColor: Color(0xFFCD4040),
        ),
      );
      return;
    }

    // Đăng ký thành công → chuyển sang Page3
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Page3()),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool isPassword = false,
    bool? obscureText,
    VoidCallback? onToggleVisibility,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      width: 307,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(150),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText ?? false,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            color: Color(0xFF766767),
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 27, vertical: 15),
          suffixIcon: isPassword
              ? GestureDetector(
                  onTap: onToggleVisibility,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Icon(
                      (obscureText ?? true) ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xFF766767),
                      size: 20,
                    ),
                  ),
                )
              : null,
        ),
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1A099),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SizedBox(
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

              // Nội dung form
              Positioned.fill(
                top: 132,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Tiêu đề
                      const Text(
                        'Đăng ký tài khoản!',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Phụ đề
                      const Text(
                        'Hãy điền đầy đủ thông tin ở bên dưới',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 39),

                      // Input: Họ và tên
                      _buildTextField(
                        controller: _nameController,
                        hintText: 'Nhập đầy đủ họ và tên của bạn',
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 25),

                      // Input: Email
                      _buildTextField(
                        controller: _emailController,
                        hintText: 'Nhập email của bạn',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 25),

                      // Input: Mật khẩu
                      _buildTextField(
                        controller: _passwordController,
                        hintText: 'Nhập mật khẩu',
                        isPassword: true,
                        obscureText: _obscurePassword,
                        onToggleVisibility: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                      const SizedBox(height: 25),

                      // Input: Xác nhận mật khẩu
                      _buildTextField(
                        controller: _confirmPasswordController,
                        hintText: 'Xác nhận mật khẩu',
                        isPassword: true,
                        obscureText: _obscureConfirmPassword,
                        onToggleVisibility: () {
                          setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                        },
                      ),

                      const SizedBox(height: 60),

                      // Nút Đăng ký
                      GestureDetector(
                        onTap: _handleRegister,
                        child: Container(
                          width: 325,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFFCD4040),
                          ),
                          child: const Text(
                            'Đăng ký',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Đã có tài khoản? Đăng nhập
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Đã có tài khoản? ',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Page3(),
                                ),
                              );
                            },
                            child: const Text(
                              'Đăng nhập',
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

                      const SizedBox(height: 40),
                    ],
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