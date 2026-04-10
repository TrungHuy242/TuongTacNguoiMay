import 'package:flutter/material.dart';

const String _backgroundImage = 'image/source/image16.png';

class ReservationScreenNew extends StatefulWidget {
  const ReservationScreenNew({super.key});

  @override
  State<ReservationScreenNew> createState() => _ReservationScreenNewState();
}

class _ReservationScreenNewState extends State<ReservationScreenNew> {
  int? selectedDateIndex;
  int? selectedTimeIndex;

  final List<DateOption> dates = const [
    DateOption(day: 'Thu', date: '21'),
    DateOption(day: 'Fri', date: '22'),
    DateOption(day: 'Sat', date: '23', isHighlighted: true),
    DateOption(day: 'Sun', date: '24'),
    DateOption(day: 'Mon', date: '25'),
  ];

  final List<String> times = const [
    '16:00',
    '17:00',
    '18:00',
    '19:00',
    '20:00',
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
                child: Stack(
                  children: [
                    // Hero image + fade gradient
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 500,
                              width: double.infinity,
                              child: ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(40),
                                  topRight: Radius.circular(40),
                                ),
                                child: Image.asset(
                                  _backgroundImage,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0xFF2a1060),
                                          Color(0xFF130b2b),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(color: const Color(0xFF130b2b)),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Gradient fade over image bottom
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 280,
                      height: 220,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xFF130b2b)],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Content
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Nav
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _NavButton(
                                icon: Icons.arrow_back,
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  '/reservation',
                                ),
                              ),
                              _NavButton(
                                icon: Icons.more_vert,
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),

                        // Spacer to push content below hero image
                        const SizedBox(height: 300),

                        // Movie title + description
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Doctor Strange',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const Text(
                                'in the Multiverse of Madness',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFDFDFDF),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 14),
                              RichText(
                                textAlign: TextAlign.left,
                                text: const TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          'Dr. Stephen Strange casts a forbidden spell that opens the doorway to the multiverse, including alternate versions of... ',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                        height: 1.5,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'read more',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Section title
                        const Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Select date and time',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Date selector
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _DateSelector(
                            dates: dates,
                            selectedIndex: selectedDateIndex,
                            onDateSelected: (i) =>
                                setState(() => selectedDateIndex = i),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Time selector
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _TimeSelector(
                            times: times,
                            selectedIndex: selectedTimeIndex,
                            onTimeSelected: (i) =>
                                setState(() => selectedTimeIndex = i),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Reservation button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _ReservationButton(
                            onPressed: () {
                              if (selectedDateIndex != null &&
                                  selectedTimeIndex != null) {
                                Navigator.pushNamed(context, '/login');
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please select date and time',
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Nav Button ──────────────────────────────────────────────────────────────
class _NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _NavButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

// ─── Date Selector ───────────────────────────────────────────────────────────
class _DateSelector extends StatelessWidget {
  final List<DateOption> dates;
  final int? selectedIndex;
  final Function(int) onDateSelected;

  const _DateSelector({
    required this.dates,
    required this.selectedIndex,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Wave: center card is tallest and sits highest
    // indices: 0   1    2    3   4
    // height:  72  80  100   80  72
    // topOff:  52  32    0   32  52
    final heights = [72.0, 80.0, 100.0, 80.0, 72.0];
    final topOffsets = [52.0, 32.0, 0.0, 32.0, 52.0];
    final widths = [52.0, 56.0, 68.0, 56.0, 52.0];
    // spacing between cards
    const cardSpacing = 62.0;
    const containerWidth = 350.0;

    return SizedBox(
      height: 120,
      width: containerWidth,
      child: Stack(
        children: List.generate(dates.length, (index) {
          final left =
              index * cardSpacing +
              (containerWidth - cardSpacing * 4 - widths[index]) / 2;
          return Positioned(
            left: left,
            top: topOffsets[index],
            child: GestureDetector(
              onTap: () => onDateSelected(index),
              child: _DateCard(
                date: dates[index],
                isSelected: selectedIndex == index,
                height: heights[index],
                width: widths[index],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  final DateOption date;
  final bool isSelected;
  final double height;
  final double width;

  const _DateCard({
    required this.date,
    required this.isSelected,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    late Color borderColor;
    late List<Color> gradientColors;

    if (isSelected) {
      borderColor = const Color(0xFFFFD700);
      gradientColors = [const Color(0xFFFFD700), const Color(0xFFFFA500)];
    } else if (date.isHighlighted) {
      borderColor = const Color(0xFFfe53bb);
      gradientColors = [const Color(0xFFc0126b), const Color(0xFF3a1580)];
    } else {
      borderColor = const Color(0xFF09fbd3);
      gradientColors = [const Color(0xFF3a1a80), const Color(0xFF1a1a30)];
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: isSelected ? 2.5 : 1.5),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: borderColor.withOpacity(0.5),
                  blurRadius: 14,
                  spreadRadius: 2,
                ),
              ]
            : date.isHighlighted
            ? [
                BoxShadow(
                  color: const Color(0xFFfe53bb).withOpacity(0.3),
                  blurRadius: 8,
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            date.day,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.white70,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date.date,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.white,
              fontSize: date.isHighlighted ? 18 : 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Time Selector ────────────────────────────────────────────────────────────
class _TimeSelector extends StatelessWidget {
  final List<String> times;
  final int? selectedIndex;
  final Function(int) onTimeSelected;

  const _TimeSelector({
    required this.times,
    required this.selectedIndex,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Wave: center sits highest
    final topOffsets = [38.0, 20.0, 0.0, 20.0, 38.0];
    const cardW = 56.0;
    const spacing = 62.0;
    const containerWidth = 350.0;

    return SizedBox(
      height: 72,
      width: containerWidth,
      child: Stack(
        children: List.generate(times.length, (index) {
          final left =
              index * spacing + (containerWidth - spacing * 4 - cardW) / 2;
          return Positioned(
            left: left,
            top: topOffsets[index],
            child: GestureDetector(
              onTap: () => onTimeSelected(index),
              child: _TimeCard(
                time: times[index],
                isSelected: selectedIndex == index,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TimeCard extends StatelessWidget {
  final String time;
  final bool isSelected;

  const _TimeCard({required this.time, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected
        ? const Color(0xFFFFD700)
        : const Color(0xFF09fbd3);
    final gradientColors = isSelected
        ? [const Color(0xFFFFD700), const Color(0xFFFFA500)]
        : [const Color(0xFF3a1a80), const Color(0xFF1a1a30)];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 56,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: isSelected ? 2.5 : 1.5),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: borderColor.withOpacity(0.5),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          time,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ─── Reservation Button ───────────────────────────────────────────────────────
class _ReservationButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _ReservationButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Color(0xFFe0367f), Color(0xFF8B2FC9), Color(0xFF6a11cb)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFe0367f).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'Reservation',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Data Model ──────────────────────────────────────────────────────────────
class DateOption {
  final String day;
  final String date;
  final bool isHighlighted;

  const DateOption({
    required this.day,
    required this.date,
    this.isHighlighted = false,
  });
}
