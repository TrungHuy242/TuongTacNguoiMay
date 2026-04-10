import 'package:flutter/material.dart';
import 'dart:math' as math;

class Page4 extends StatefulWidget {
  const Page4({super.key});

  @override
  State<Page4> createState() => _Page4State();
}

class _Page4State extends State<Page4> {
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Học chương trình máy 12 giờ trưa', 'done': true},
    {'title': 'Học nấu ăn lúc 1 giờ chiều', 'done': false},
    {'title': 'Đón con lúc 2 giờ chiều', 'done': false},
    {'title': 'Nấu bữa tối lúc 6h tối', 'done': false},
    {'title': 'Đến thăm mẹ lúc 8 giờ tối', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            // Banner đỏ phía trên
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 338,
                color: const Color(0x9ECD4040),
              ),
            ),

            // Hình trang trí - ellipse-2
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

            // Avatar người dùng
            // Avatar người dùng
            Positioned(
              top: 118,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 132,
                  height: 132,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFD0D0), // Giữ màu nền đề phòng ảnh trong suốt
                    image: DecorationImage(
                      image: AssetImage('assets/img/ellipse-3.png'),
                      fit: BoxFit.cover, 
                    ),
                  ),
                ),
              ),
            ),
            // Chào mừng người dùng
            const Positioned(
              top: 279,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Chào mừng người dùng',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),

            // Đồng hồ analog
            Positioned(
              top: 370,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 119,
                  height: 119,
                  child: CustomPaint(
                    painter: _ClockPainter(),
                  ),
                ),
              ),
            ),

            // Chào buổi chiều
            const Positioned(
              top: 351,
              right: 44,
              child: Text(
                'Chào buổi chiều',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),

            // Danh sách nhiệm vụ - tiêu đề
            const Positioned(
              top: 506,
              left: 24,
              child: Text(
                'Danh sách nhiệm vụ',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),

            // Card danh sách nhiệm vụ
            Positioned(
              top: 539,
              left: 24,
              right: 24,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x40000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header "Nhiệm vụ hàng ngày"
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Nhiệm vụ hàng ngày',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          size: 18,
                          color: Colors.black,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Danh sách task
                    ...List.generate(_tasks.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _tasks[index]['done'] = !_tasks[index]['done'];
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 17,
                                height: 17,
                                decoration: BoxDecoration(
                                  color: _tasks[index]['done']
                                      ? const Color(0xFFE07676)
                                      : Colors.white,
                                  border: Border.all(color: Colors.black, width: 2),
                                ),
                                child: _tasks[index]['done']
                                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _tasks[index]['title'],
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                    fontSize: 12,
                                    decoration: _tasks[index]['done']
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter vẽ đồng hồ analog
class _ClockPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Vẽ nền tròn
    final bgPaint = Paint()
      ..color = const Color(0xFFFFD0D0)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, bgPaint);

    // Vẽ số giờ
    final textStyle = const TextStyle(
      fontFamily: 'Inter',
      fontWeight: FontWeight.w700,
      color: Color(0xFFAF4545),
      fontSize: 13,
    );

    final positions = {
      '12': Offset(center.dx - 8, center.dy - radius + 4),
      '3': Offset(center.dx + radius - 18, center.dy - 8),
      '6': Offset(center.dx - 5, center.dy + radius - 18),
      '9': Offset(center.dx - radius + 4, center.dy - 8),
    };

    positions.forEach((label, pos) {
      final tp = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, pos);
    });

    // Kim trung tâm
    final dotPaint = Paint()
      ..color = const Color(0xFF9A3131)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 6, dotPaint);

    // Kim giờ (chỉ 4 giờ ~ 120°)
    final hourPaint = Paint()
      ..color = const Color(0xF2C51212)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final hourAngle = math.pi / 2 - (4 * 30) * math.pi / 180;
    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius * 0.5) * math.cos(hourAngle),
        center.dy - (radius * 0.5) * math.sin(hourAngle),
      ),
      hourPaint,
    );

    // Kim phút (chỉ 56 phút ~ 336°)
    final minutePaint = Paint()
      ..color = const Color(0xA1C51212)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final minuteAngle = math.pi / 2 - (56 * 6) * math.pi / 180;
    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius * 0.7) * math.cos(minuteAngle),
        center.dy - (radius * 0.7) * math.sin(minuteAngle),
      ),
      minutePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}