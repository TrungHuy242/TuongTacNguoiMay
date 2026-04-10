import 'package:flutter/material.dart';
import 'dart:math' as math;

const String _ticketImage1 = 'image/source/Scarlet_Witch.png';

class MobileTicketScreen extends StatefulWidget {
  const MobileTicketScreen({super.key});

  @override
  State<MobileTicketScreen> createState() => _MobileTicketScreenState();
}

class _MobileTicketScreenState extends State<MobileTicketScreen> {
  int selectedTabIndex = 2;
  int _currentTicket = 0;

  final List<_TicketData> tickets = const [
    _TicketData(
      imageUrl: _ticketImage1,
      movieTitle: 'Doctor Strange',
      subtitle: 'in the Multiverse of Madness',
      date: 'April 23',
      time: '6 p.m.',
      row: '2',
      seats: '9, 10',
    ),
    _TicketData(
      imageUrl: _ticketImage1,
      movieTitle: 'Doctor Strange',
      subtitle: 'in the Multiverse of Madness',
      date: 'April 24',
      time: '8 p.m.',
      row: '3',
      seats: '5, 6',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardWidth = size.width < 400 ? size.width * 0.95 : 390.0;

    return Scaffold(
      backgroundColor: const Color(0xFF0a0015),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: cardWidth,
              child: Container(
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
                    // Status bar
                    _buildStatusBar(),
                    const SizedBox(height: 4),
                    // Top nav
                    _buildTopNav(context),
                    const SizedBox(height: 16),
                    // Description
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      child: Text(
                        'Once you buy a movie ticket simply scan the barcode to acces to your movie.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Ticket carousel
                    _buildTicketCarousel(),
                    const SizedBox(height: 20),
                    // Dot indicators
                    _buildDots(),
                    const SizedBox(height: 24),
                    // Tab bar
                    _buildTabBar(context),
                  ],
                ),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Mobile Ticket',
            style: TextStyle(
              color: Color(0xFFDFDFDF),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          _CircleButton(icon: Icons.more_vert, onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildTicketCarousel() {
    return SizedBox(
      height: 420,
      child: PageView.builder(
        itemCount: tickets.length,
        controller: PageController(viewportFraction: 0.78),
        onPageChanged: (i) => setState(() => _currentTicket = i),
        itemBuilder: (context, index) {
          final isActive = index == _currentTicket;
          return AnimatedScale(
            scale: isActive ? 1.0 : 0.88,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: AnimatedRotation(
              turns: isActive ? -0.02 : 0.02,
              duration: const Duration(milliseconds: 300),
              child: _TicketCard(data: tickets[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(tickets.length, (i) {
        final isActive = i == _currentTicket;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF9b59b6)
                : Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0d0520),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _TabIcon(
                icon: Icons.home_outlined,
                isSelected: selectedTabIndex == 0,
                onTap: () => setState(() => selectedTabIndex = 0),
              ),
              _TabIcon(
                icon: Icons.location_on_outlined,
                isSelected: selectedTabIndex == 1,
                onTap: () => setState(() => selectedTabIndex = 1),
              ),
              const SizedBox(width: 64),
              _TabIcon(
                icon: Icons.grid_view_outlined,
                isSelected: selectedTabIndex == 3,
                onTap: () => setState(() => selectedTabIndex = 3),
              ),
              _TabIcon(
                icon: Icons.person_outline,
                isSelected: selectedTabIndex == 4,
                onTap: () => setState(() => selectedTabIndex = 4),
              ),
            ],
          ),
          // Center floating ticket button
          GestureDetector(
            onTap: () => setState(() => selectedTabIndex = 2),
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFb366d9), Color(0xFF6a11cb)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9b3cbf).withOpacity(0.55),
                    blurRadius: 22,
                    spreadRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.confirmation_number_outlined,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Ticket Card ─────────────────────────────────────────────────────────────
class _TicketCard extends StatelessWidget {
  final _TicketData data;

  const _TicketCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7b2cbf).withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            // ── Image section ──────────────────────────────
            Expanded(
              flex: 6,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    data.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF4a1080), Color(0xFF1a0535)],
                        ),
                      ),
                    ),
                  ),
                  // Gradient fade to info section
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 80,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Color(0xFFf5f0ff)],
                        ),
                      ),
                    ),
                  ),
                  // Movie title overlay
                  Positioned(
                    top: 16,
                    left: 14,
                    right: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.movieTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            shadows: [
                              Shadow(color: Colors.black54, blurRadius: 8),
                            ],
                          ),
                        ),
                        Text(
                          data.subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Notch divider ───────────────────────────────
            _TicketNotch(),

            // ── Info section ────────────────────────────────
            Container(
              color: const Color(0xFFf5f0ff),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Date / Time row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _InfoLabel(label: 'Date', value: data.date),
                      _InfoLabel(label: 'Time', value: data.time),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Row / Seats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _InfoLabel(label: 'Row', value: data.row),
                      _InfoLabel(label: 'Seats', value: data.seats),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Barcode
                  _Barcode(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Ticket Notch ────────────────────────────────────────────────────────────
class _TicketNotch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 20),
      painter: _NotchPainter(),
    );
  }
}

class _NotchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFf5f0ff);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Left notch
    final notchPaint = Paint()..color = const Color(0xFF130b2b);
    canvas.drawCircle(Offset(-1, size.height / 2), 14, notchPaint);
    // Right notch
    canvas.drawCircle(Offset(size.width + 1, size.height / 2), 14, notchPaint);

    // Dashed line
    final dashPaint = Paint()
      ..color = const Color(0xFFccbbee)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    double startX = 20;
    final y = size.height / 2;
    while (startX < size.width - 20) {
      canvas.drawLine(
        Offset(startX, y),
        Offset(startX + dashWidth, y),
        dashPaint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_NotchPainter old) => false;
}

// ─── Info Label ──────────────────────────────────────────────────────────────
class _InfoLabel extends StatelessWidget {
  final String label;
  final String value;

  const _InfoLabel({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(
              color: Color(0xFF7b2cbf),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              color: Color(0xFF1a0535),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Barcode ─────────────────────────────────────────────────────────────────
class _Barcode extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: CustomPaint(
        size: const Size(double.infinity, 44),
        painter: _BarcodePainter(),
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1a0535)
      ..style = PaintingStyle.fill;

    final random = math.Random(42);
    double x = 0;
    while (x < size.width) {
      final barWidth = (random.nextDouble() * 3 + 1).roundToDouble();
      final gap = (random.nextDouble() * 3 + 1).roundToDouble();
      canvas.drawRect(Rect.fromLTWH(x, 0, barWidth, size.height), paint);
      x += barWidth + gap;
    }
  }

  @override
  bool shouldRepaint(_BarcodePainter old) => false;
}

// ─── Circle Button ────────────────────────────────────────────────────────────
class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CircleButton({required this.icon, required this.onPressed});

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

// ─── Tab Icon ─────────────────────────────────────────────────────────────────
class _TabIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabIcon({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        color: isSelected
            ? const Color(0xFFb366d9)
            : Colors.white.withOpacity(0.4),
        size: 26,
      ),
    );
  }
}

// ─── Data Model ───────────────────────────────────────────────────────────────
class _TicketData {
  final String imageUrl;
  final String movieTitle;
  final String subtitle;
  final String date;
  final String time;
  final String row;
  final String seats;

  const _TicketData({
    required this.imageUrl,
    required this.movieTitle,
    required this.subtitle,
    required this.date,
    required this.time,
    required this.row,
    required this.seats,
  });
}
