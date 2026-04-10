import 'package:flutter/material.dart';

const _avatar1Asset = 'picture/03f638ca-42b8-48cc-b744-3d4b3be96c93.png';
const _avatar2Asset = 'picture/9926d33e-9d6c-49d9-a65b-0ec96a17204a.png';
const _avatar3Asset = 'picture/c76ed31c-8c68-4736-87a1-d1c11546e52b.png';
const _avatar4Asset = 'picture/f38f18dc-f943-4ddb-8ca6-7a73a2e5687b.png';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFD7D7D7),
                        width: 2,
                      ),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.chevron_left,
                        size: 34,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 32,
                        height: 1.18,
                        fontWeight: FontWeight.w800,
                      ),
                      children: [
                        TextSpan(
                          text: 'Which ',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextSpan(
                          text: 'Friend Do',
                          style: TextStyle(color: Color(0xFF9A9A9A)),
                        ),
                        TextSpan(
                          text: '\nYou Meet?',
                          style: TextStyle(color: Color(0xFF9A9A9A)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _avatar(68, [
                          const Color(0xFFB968FF),
                          const Color(0xFF7C4CFF),
                        ], _avatar1Asset),
                        const SizedBox(width: 14),
                        _avatar(
                          68,
                          [const Color(0xFF8FD6FF), const Color(0xFF5AA4D7)],
                          _avatar2Asset,
                          badge: '+',
                        ),
                        const SizedBox(width: 14),
                        _avatar(68, [
                          const Color(0xFF57C7F5),
                          const Color(0xFF2B86C5),
                        ], _avatar3Asset),
                        const SizedBox(width: 14),
                        _avatar(68, [
                          const Color(0xFFFFA3B2),
                          const Color(0xFFFF8A6B),
                        ], _avatar4Asset),
                        const SizedBox(width: 14),
                        _avatar(68, [
                          const Color(0xFFD8D8D8),
                          const Color(0xFFAFAFAF),
                        ], null),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  const _ActionCard(
                    icon: Icons.mic_none_rounded,
                    text: 'Voice Call',
                  ),
                  const SizedBox(height: 14),
                  const _ActionCard(
                    icon: Icons.location_on_outlined,
                    text: 'Go to friend location',
                  ),
                  const SizedBox(height: 14),
                  const _ActionCard(
                    icon: Icons.videocam_outlined,
                    text: 'Video Call',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: Color(0xFFF4F1F0)),
                      child: CustomPaint(painter: _MapPainter()),
                    ),
                  ),
                  Positioned(
                    left: 48,
                    top: 118,
                    child: _marker(
                      const Color(0xFFD8B1FF),
                      const Color(0xFF9953F0),
                      _avatar1Asset,
                    ),
                  ),
                  Positioned(
                    right: 42,
                    bottom: 54,
                    child: _marker(
                      const Color(0xFFFFC0C0),
                      const Color(0xFFFF8D8D),
                      _avatar4Asset,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _avatar(double s, List<Color> c, String? asset, {String? badge}) {
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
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
                      : DecorationImage(
                          image: AssetImage(asset),
                          fit: BoxFit.cover,
                        ),
                ),
                child: asset == null
                    ? Icon(
                        Icons.account_circle_rounded,
                        color: Colors.black54,
                        size: s * 0.5,
                      )
                    : null,
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF4E69FF),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _marker(Color c, Color pin, String? asset) {
    return SizedBox(
      width: 120,
      height: 138,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 34,
            child: Transform.rotate(
              angle: -0.14,
              child: Container(
                width: 84,
                height: 72,
                decoration: BoxDecoration(
                  color: c,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: pin.withOpacity(0.7), width: 2),
                ),
              ),
            ),
          ),
          Column(
            children: [
              Icon(Icons.location_on, size: 52, color: pin),
              Transform.translate(
                offset: const Offset(0, -38),
                child: Container(
                  width: 26,
                  height: 26,
                  padding: const EdgeInsets.all(1.5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: pin, width: 2),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      image: asset == null
                          ? null
                          : DecorationImage(
                              image: AssetImage(asset),
                              fit: BoxFit.cover,
                            ),
                    ),
                    child: asset == null
                        ? Icon(
                            Icons.account_circle_rounded,
                            color: pin,
                            size: 14,
                          )
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    height: 62,
    padding: const EdgeInsets.symmetric(horizontal: 22),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: Color(0x12000000),
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      children: [
        Icon(icon, size: 30),
        const SizedBox(width: 8),
        const Icon(Icons.more_vert, size: 24),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

class _MapPainter extends CustomPainter {
  const _MapPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = const Color(0xFFD4DFEA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final minor = Paint()
      ..color = const Color(0xFFDDE5EE)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final roads = <List<Offset>>[
      [
        Offset(size.width * 0.00, size.height * 0.16),
        Offset(size.width * 0.12, size.height * 0.05),
        Offset(size.width * 0.23, size.height * 0.22),
        Offset(size.width * 0.44, size.height * 0.14),
        Offset(size.width * 0.56, size.height * 0.34),
      ],
      [
        Offset(size.width * 0.58, size.height * 0.12),
        Offset(size.width * 0.67, size.height * 0.42),
        Offset(size.width * 0.80, size.height * 0.58),
        Offset(size.width * 0.94, size.height * 0.92),
      ],
      [
        Offset(size.width * 0.00, size.height * 0.48),
        Offset(size.width * 0.30, size.height * 0.42),
        Offset(size.width * 0.55, size.height * 0.47),
        Offset(size.width * 0.86, size.height * 0.40),
        Offset(size.width * 1.00, size.height * 0.38),
      ],
      [
        Offset(size.width * 0.18, size.height * 0.70),
        Offset(size.width * 0.34, size.height * 0.60),
        Offset(size.width * 0.50, size.height * 0.83),
        Offset(size.width * 0.82, size.height * 0.74),
      ],
      [
        Offset(size.width * 0.36, size.height * 0.00),
        Offset(size.width * 0.42, size.height * 0.30),
        Offset(size.width * 0.45, size.height * 0.56),
        Offset(size.width * 0.48, size.height * 0.97),
      ],
    ];
    for (final pts in roads) {
      final p = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (final o in pts.skip(1)) {
        p.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(p, road);
    }
    final minors = <List<Offset>>[
      [
        Offset(size.width * 0.10, size.height * 0.26),
        Offset(size.width * 0.18, size.height * 0.46),
        Offset(size.width * 0.24, size.height * 0.74),
      ],
      [
        Offset(size.width * 0.24, size.height * 0.16),
        Offset(size.width * 0.46, size.height * 0.20),
        Offset(size.width * 0.70, size.height * 0.24),
        Offset(size.width * 0.90, size.height * 0.22),
      ],
      [
        Offset(size.width * 0.29, size.height * 0.50),
        Offset(size.width * 0.33, size.height * 0.82),
      ],
      [
        Offset(size.width * 0.66, size.height * 0.46),
        Offset(size.width * 0.72, size.height * 0.78),
      ],
      [
        Offset(size.width * 0.18, size.height * 0.91),
        Offset(size.width * 0.32, size.height * 0.84),
      ],
    ];
    for (final pts in minors) {
      final p = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (final o in pts.skip(1)) {
        p.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(p, minor);
    }
    final blocks = [
      Rect.fromLTWH(
        size.width * 0.00,
        size.height * 0.47,
        size.width * 0.26,
        size.height * 0.13,
      ),
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.49,
        size.width * 0.19,
        size.height * 0.12,
      ),
      Rect.fromLTWH(
        size.width * 0.54,
        size.height * 0.61,
        size.width * 0.20,
        size.height * 0.12,
      ),
      Rect.fromLTWH(
        size.width * 0.72,
        size.height * 0.14,
        size.width * 0.18,
        size.height * 0.12,
      ),
    ];
    final blockPaint = Paint()..color = const Color(0xFFEEE8E5);
    for (final r in blocks) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(12)),
        blockPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
