import 'package:flutter/material.dart';

// Đảm bảo bạn import đúng tên file chứa Page1 của bạn nhé
// Ví dụ: file của bạn tên là page1.dart thì import như dưới đây
import 'page1.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      // Ẩn dải ruy băng "DEBUG" ở góc phải màn hình cho đẹp mắt
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        // Cấu hình màu chủ đạo cho app (nếu cần)
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFCD4040)),
        useMaterial3: true,
      ),
      // Đặt Page1 làm màn hình hiển thị đầu tiên
      home: const Page1(), 
    );
  }
}