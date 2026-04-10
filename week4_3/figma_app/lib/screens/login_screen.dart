import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Set<int> selectedSeats = {};

  // Seat config: seatId -> status ('available', 'reserved')
  final Map<int, String> seatStatus = {
    1: 'reserved',
    2: 'reserved',
    3: 'reserved',
    4: 'reserved',
    5: 'reserved',
    6: 'reserved',
    7: 'reserved',
    8: 'available',
    9: 'available',
    10: 'available',
    11: 'available',
    12: 'available',
    13: 'available',
    14: 'available',
    15: 'available',
    16: 'available',
    17: 'available',
    18: 'available',
    19: 'available',
    20: 'available',
    21: 'available',
    22: 'available',
    23: 'available',
    24: 'available',
    25: 'available',
    26: 'available',
    27: 'available',
    28: 'available',
    29: 'available',
    30: 'available',
    31: 'available',
    32: 'available',
    33: 'available',
    34: 'available',
    35: 'available',
    36: 'available',
    37: 'available',
    38: 'available',
    39: 'available',
    40: 'available',
    41: 'available',
    42: 'available',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0015),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 390),
              decoration: BoxDecoration(
                color: const Color(0xFF130b2b),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 40,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  // Status Bar
                  _buildStatusBar(),
                  const SizedBox(height: 8),
                  // Top Navigation
                  _buildTopNav(context),
                  const SizedBox(height: 32),
                  // Screen arc
                  _buildScreenArc(),
                  const SizedBox(height: 40),
                  // Seats Grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _SeatsGrid(
                      seatStatus: seatStatus,
                      selectedSeats: selectedSeats,
                      onSeatSelected: (seatId) {
                        if (seatStatus[seatId] == 'reserved') return;
                        setState(() {
                          if (selectedSeats.contains(seatId)) {
                            selectedSeats.remove(seatId);
                          } else {
                            selectedSeats.add(seatId);
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Legend
                  _buildLegend(),
                  const SizedBox(height: 24),
                  // Bottom booking card
                  _buildBottomCard(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '9:41',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
          Row(
            children: const [
              Icon(Icons.signal_cellular_4_bar, color: Colors.white, size: 14),
              SizedBox(width: 5),
              Icon(Icons.wifi, color: Colors.white, size: 14),
              SizedBox(width: 5),
              Icon(Icons.battery_full, color: Colors.white, size: 14),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _NavButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.pushNamed(context, '/reservation'),
          ),
          const Expanded(
            child: Text(
              'Choose Seats',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFDFDFDF),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          _NavButton(icon: Icons.calendar_today_outlined, onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildScreenArc() {
    return SizedBox(
      height: 60,
      width: 320,
      child: CustomPaint(
        painter: _ScreenArcPainter(),
        child: const Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'SCREEN',
              style: TextStyle(
                color: Color(0xFFe0367f),
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _LegendDot(color: Color(0xFF4a4060), label: 'Available'),
        SizedBox(width: 20),
        _LegendDot(color: Color(0xFFe0367f), label: 'Reserved'),
        SizedBox(width: 20),
        _LegendDot(color: Color(0xFF00FFFF), label: 'Selected'),
      ],
    );
  }

  Widget _buildBottomCard(BuildContext context) {
    final sorted = selectedSeats.toList()..sort();
    final seatLabel = sorted.isEmpty ? '—' : sorted.join(', ');
    final total = selectedSeats.length * 30;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7b2cbf), Color(0xFF3a0f6e)],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  text: 'April 28, 2022',
                  subText: '6 p.m.',
                ),
                const SizedBox(height: 16),
                _InfoRow(
                  icon: Icons.confirmation_num_outlined,
                  text: selectedSeats.isEmpty
                      ? 'No seats selected'
                      : 'VIP Section  •  Seat $seatLabel',
                ),
                const SizedBox(height: 16),
                _InfoRow(
                  icon: Icons.shopping_cart_outlined,
                  text: 'Total: \$$total',
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () {
              if (selectedSeats.isNotEmpty) {
                Navigator.pushNamed(context, '/ticket');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please select at least one seat'),
                  ),
                );
              }
            },
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF9b59b6), Color(0xFF4a0e8f)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7b2cbf).withOpacity(0.6),
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.white,
                    size: 22,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Buy',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Screen Arc Painter ───────────────────────────────────────────────────────
class _ScreenArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFe0367f)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    final path = Path();
    path.moveTo(0, size.height * 0.6);
    path.quadraticBezierTo(
      size.width / 2,
      -size.height * 0.3,
      size.width,
      size.height * 0.6,
    );
    canvas.drawPath(path, paint);

    // Solid line on top of glow
    paint.maskFilter = null;
    paint.strokeWidth = 2;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ScreenArcPainter oldDelegate) => false;
}

// ─── Seats Grid ──────────────────────────────────────────────────────────────
class _SeatsGrid extends StatelessWidget {
  final Map<int, String> seatStatus;
  final Set<int> selectedSeats;
  final Function(int) onSeatSelected;

  const _SeatsGrid({
    required this.seatStatus,
    required this.selectedSeats,
    required this.onSeatSelected,
  });

  @override
  Widget build(BuildContext context) {
    final rows = [
      [1, 2, 3],
      [4, 5, 6, 7],
      [8, 9, 10, 11, 12, 13, 14, 15],
      [16, 17, 18, 19, 20, 21, 22, 23, 24],
      [25, 26, 27, 28, 29, 30, 31, 32, 33],
      [34, 35, 36, 37, 38, 39, 40, 41, 42],
    ];

    return Column(
      children: rows.map((rowSeats) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: rowSeats.map((id) {
              final status = seatStatus[id] ?? 'available';
              final isSelected = selectedSeats.contains(id);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () => onSeatSelected(id),
                  child: _SeatShape(
                    isSelected: isSelected,
                    isReserved: status == 'reserved',
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

class _SeatShape extends StatelessWidget {
  final bool isSelected;
  final bool isReserved;

  const _SeatShape({required this.isSelected, required this.isReserved});

  @override
  Widget build(BuildContext context) {
    Color seatColor;
    if (isSelected) {
      seatColor = const Color(0xFF00FFFF);
    } else if (isReserved) {
      seatColor = const Color(0xFFe0367f);
    } else {
      seatColor = const Color(0xFF3d2e5e);
    }

    return SizedBox(
      width: 28,
      height: 24,
      child: CustomPaint(painter: _SeatPainter(color: seatColor)),
    );
  }
}

class _SeatPainter extends CustomPainter {
  final Color color;
  const _SeatPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    // Seat base (bottom rectangle)
    final baseRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, h * 0.38, w, h * 0.62),
      bottomLeft: const Radius.circular(4),
      bottomRight: const Radius.circular(4),
    );
    canvas.drawRRect(baseRect, paint);

    // Seat back (top rounded part)
    final backRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.08, 0, w * 0.84, h * 0.55),
      topLeft: const Radius.circular(5),
      topRight: const Radius.circular(5),
    );
    canvas.drawRRect(backRect, paint);

    // Armrests
    final armLeft = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, h * 0.38, w * 0.1, h * 0.38),
      topLeft: const Radius.circular(3),
      bottomLeft: const Radius.circular(3),
    );
    canvas.drawRRect(armLeft, paint);

    final armRight = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.9, h * 0.38, w * 0.1, h * 0.38),
      topRight: const Radius.circular(3),
      bottomRight: const Radius.circular(3),
    );
    canvas.drawRRect(armRight, paint);

    // Darker seat cushion detail
    final cushionPaint = Paint()
      ..color = color.withOpacity(0.6)
      ..style = PaintingStyle.fill;
    final cushion = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.12, h * 0.5, w * 0.76, h * 0.42),
      bottomLeft: const Radius.circular(3),
      bottomRight: const Radius.circular(3),
    );
    canvas.drawRRect(cushion, cushionPaint);
  }

  @override
  bool shouldRepaint(_SeatPainter old) => old.color != color;
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────
class _NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _NavButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? subText;

  const _InfoRow({required this.icon, required this.text, this.subText});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(color: Color(0xFFDFDFDF), fontSize: 14),
        ),
        if (subText != null) ...[
          const SizedBox(width: 8),
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            subText!,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ],
    );
  }
}
