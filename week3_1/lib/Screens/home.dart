import 'package:flutter/material.dart';
import 'detail.dart';

const _avatar1Asset = 'picture/03f638ca-42b8-48cc-b744-3d4b3be96c93.png';
const _avatar2Asset = 'picture/9926d33e-9d6c-49d9-a65b-0ec96a17204a.png';
const _avatar3Asset = 'picture/c76ed31c-8c68-4736-87a1-d1c11546e52b.png';
const _avatar4Asset = 'picture/f38f18dc-f943-4ddb-8ca6-7a73a2e5687b.png';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 74,
                    height: 74,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE1E1E1),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(child: _TuneGlyph()),
                  ),
                  _avatar(66, [
                    const Color(0xFF8FD6FF),
                    const Color(0xFF5AA4D7),
                  ], _avatar1Asset),
                ],
              ),
              const SizedBox(height: 26),
              Row(
                children: const [
                  _ArrowCircle(icon: Icons.chevron_left),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Friday, 4 december',
                          style: TextStyle(
                            color: Color(0xFFD8D8D8),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'This Weed',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _ArrowCircle(icon: Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 26),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DetailScreen()),
                ),
                child: Container(
                  height: 172,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFA9B0FF), Color(0xFF4665FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 168,
                        top: -10,
                        bottom: -10,
                        child: Transform.rotate(
                          angle: -0.32,
                          child: Container(
                            width: 74,
                            color: Colors.black.withOpacity(0.12),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(28, 28, 24, 22),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Meeting',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'With your friends',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.92),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    width: 150,
                                    height: 46,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.36),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: const Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Colors.white,
                                          child: Icon(
                                            Icons.chevron_right,
                                            color: Colors.black,
                                            size: 28,
                                          ),
                                        ),
                                        SizedBox(width: 18),
                                        Text(
                                          'channel',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15.7,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 56,
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _avatar(32, [
                                    const Color(0xFFB968FF),
                                    const Color(0xFF6D4DFF),
                                  ], _avatar2Asset),
                                  _avatar(32, [
                                    const Color(0xFF66C8FF),
                                    const Color(0xFF2D8AD8),
                                  ], _avatar3Asset),
                                  _avatar(32, [
                                    const Color(0xFFFFB4B1),
                                    const Color(0xFFFF8F7A),
                                  ], _avatar4Asset),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: const [
                    _TaskCard(title: 'Eat Fast Food'),
                    SizedBox(height: 16),
                    _TaskCard(title: 'Contact a friend'),
                    SizedBox(height: 16),
                    _TaskCard(title: 'Dancing and fun'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                height: 72,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFB9B9B9)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 24),
                    Icon(Icons.insert_chart_outlined_rounded, size: 24),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFF4E69FF),
                      child: Icon(Icons.add, color: Colors.white, size: 30),
                    ),
                    Icon(Icons.settings_outlined, size: 24),
                    Icon(Icons.group_outlined, size: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(double s, List<Color> c, String? asset) {
    return Container(
      width: s,
      height: s,
      padding: EdgeInsets.all(s * 0.06),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: c),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          image: asset == null
              ? null
              : DecorationImage(image: AssetImage(asset), fit: BoxFit.cover),
        ),
        child: asset == null
            ? Icon(
                Icons.account_circle_rounded,
                color: Colors.black54,
                size: s * 0.52,
              )
            : null,
      ),
    );
  }
}

class _ArrowCircle extends StatelessWidget {
  const _ArrowCircle({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    width: 72,
    height: 72,
    decoration: BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0xFFD7D7D7), width: 2),
    ),
    child: Icon(icon, size: 34, color: Colors.black),
  );
}

class _TuneGlyph extends StatelessWidget {
  const _TuneGlyph();
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 42,
    height: 26,
    child: CustomPaint(painter: _TuneGlyphPainter()),
  );
}

class _TuneGlyphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = Paint()
      ..color = Colors.black87
      ..strokeWidth = 2.7
      ..strokeCap = StrokeCap.round;
    final a = Paint()..color = const Color(0xFFF28A63);
    final y1 = size.height * 0.35, y2 = size.height * 0.68;
    canvas.drawLine(Offset(2, y1), Offset(size.width - 6, y1), s);
    canvas.drawLine(Offset(2, y2), Offset(size.width - 14, y2), s);
    canvas.drawCircle(Offset(size.width - 4, y2), 5, a);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 78,
    child: CustomPaint(
      painter: _DashedRoundedPainter(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black87, width: 1.4),
              ),
              child: const Icon(Icons.check, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 24,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFF28A63),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF6C0A8),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                '4 - 5',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _DashedRoundedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const radius = 16.0, dash = 12.0, gap = 8.0;
    final paint = Paint()
      ..color = const Color(0xFFD9D9D9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(radius),
        ),
      );
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dash).clamp(0.0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
