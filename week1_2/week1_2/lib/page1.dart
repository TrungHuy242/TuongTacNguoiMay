import 'package:flutter/material.dart';
import 'page2.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1A099),
      // Bọc Stack bằng SizedBox để nó chiếm toàn bộ màn hình
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            // Hình trang trí 2 (.div)
            Positioned(
              left: -50,
              top: 0,
              child: Container(
                width: 164,
                height: 166,
                decoration: const BoxDecoration(
                  color: Color(0x6BB66060), // #b66060 với opacity
                  borderRadius: BorderRadius.all(Radius.elliptical(82, 83)),
                ),
              ),
            ),

            // Hình trang trí 1 (.ellipse)
            Positioned(
              left: -21,
              top: -50,
              child: Container(
                width: 177,
                height: 151,
                decoration: const BoxDecoration(
                  color: Color(0xBDC73232), // #c73232 với opacity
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

            // Icon Status bar (.group)
            Positioned(
              left: 298,
              top: 20,
              child: Image.asset(
                'assets/img/Group1.png', // Thay đổi đường dẫn ảnh theo cấu trúc dự án
                width: 79,
                height: 25,
                fit: BoxFit.cover,
              ),
            ),

            // Logo Đại học Kiến Trúc
            Positioned(
              left: 84,
              top: 123,
              child: Image.asset(
                'assets/img/logo-dhktdn-1501.png', // Thay đổi đường dẫn ảnh theo cấu trúc dự án
                width: 233,
                height: 236,
                fit: BoxFit.cover,
              ),
            ),

            // Tên trường
            const Positioned(
              left: 32,
              top: 371,
              child: Text(
                'Trường Đại Học Kiến Trúc Đà Nẵng',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontSize: 20,
                ),
              ),
            ),

            // Đoạn văn bản giới thiệu
            const Positioned(
              left: 46,
              top: 415,
              width: 313, // Cố định chiều rộng để văn bản tự xuống dòng
              child: Text(
                '“Trường Đại học Kiến trúc Đà Nẵng phát triển thành trường đại học thông minh theo định hướng ứng dụng; là một trong những trường đại học thông minh góp phần đắc lực thực hiện thành công mục tiêu chuyển đổi số quốc gia; đào tạo nguồn nhân lực chất lượng cao, có khả năng hội nhập quốc tế và đáp ứng tốt với những yêu cầu của thời đại mới; xây dựng môi trường nghiên cứu khoa học ứng dụng hiện đại, làm động lực thúc đẩy phát triển kinh tế tri thức; và góp phần nâng cao chất lượng cuộc sống của nhân dân”',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                  fontSize: 14,
                  height: 1.5, // Tăng chiều cao dòng một chút để dễ đọc hơn
                ),
                textAlign: TextAlign.justify,
              ),
            ),

            // Nút "Bắt đầu nào"
            Positioned(
              left: 44,
              top: 766,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Page2()),
                  );
                },
                child: Container(
                  width: 325,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Color(0xFFCD4040),
                  ),
                  child: const Text(
                    'Bắt đầu nào',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}