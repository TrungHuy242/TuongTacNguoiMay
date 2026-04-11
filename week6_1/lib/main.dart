import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather Watch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
      ),
      home: const WeatherWatchScreen(),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
// DATA
// ═══════════════════════════════════════════════════════════════════

const String _sunny = 'asset/img/Sunny.svg';
const String _rain  = 'asset/img/Rain_Thunder.svg';
const String _night = 'asset/img/night.svg';

class SlideData {
  final String city, day, date, temperature;
  final Color bgColor;
  final String topIcon;
  final List<String> timeIcons;
  const SlideData({
    required this.city, required this.day, required this.date,
    required this.temperature, required this.bgColor,
    required this.topIcon, required this.timeIcons,
  });
}

const List<SlideData> _slides = [
  SlideData(
    city: 'Aligarh', day: 'Saturday', date: '9 Dec', temperature: '18',
    bgColor: Color(0xFF333333), topIcon: _sunny,
    timeIcons: [_sunny, _sunny, _sunny, _night],
  ),
  SlideData(
    city: 'Delhi', day: 'Saturday', date: '9 Dec', temperature: '12',
    bgColor: Color(0xFF31CDB1), topIcon: _rain,
    timeIcons: [_sunny, _sunny, _rain, _rain],
  ),
  SlideData(
    city: 'Mumbai', day: 'Saturday', date: '9 Dec', temperature: '32',
    bgColor: Color(0xFFF96241), topIcon: _sunny,
    timeIcons: [_sunny, _sunny, _sunny, _night],
  ),
  SlideData(
    city: 'Chennai', day: 'Saturday', date: '9 Dec', temperature: '36',
    bgColor: Color(0xFF50A7C3), topIcon: _sunny,
    timeIcons: [_sunny, _sunny, _sunny, _night],
  ),
];

const List<String> _labels = ['Morning', 'Noon', 'Evening', 'Night'];

// ═══════════════════════════════════════════════════════════════════
// SCREEN
// ═══════════════════════════════════════════════════════════════════

class WeatherWatchScreen extends StatefulWidget {
  const WeatherWatchScreen({super.key});
  @override
  State<WeatherWatchScreen> createState() => _WeatherWatchScreenState();
}

class _WeatherWatchScreenState extends State<WeatherWatchScreen>
    with SingleTickerProviderStateMixin {

  int _current = 0;
  double _dragStartX = 0;

  // Swipe thủ công — không dùng PageView để tránh conflict gesture
  void _onDragStart(DragStartDetails d) => _dragStartX = d.globalPosition.dx;

  void _onDragEnd(DragEndDetails d) {
    final diff = _dragStartX - d.globalPosition.dx;
    if (diff > 30 && _current < _slides.length - 1) {
      setState(() => _current++);
    } else if (diff < -30 && _current > 0) {
      setState(() => _current--);
    }
  }

  @override
  Widget build(BuildContext context) {
    const double watchW = 196;
    const double watchH = 238;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Center(
        child: SizedBox(
          width: watchW,
          height: watchH,
          child: Stack(
            clipBehavior: Clip.none,
            children: [

              // ── Thân đồng hồ ──
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E),
                    borderRadius: BorderRadius.circular(60),
                    boxShadow: [
                      const BoxShadow(
                        color: Color(0xFF3A3A3C),
                        spreadRadius: 3,
                        blurRadius: 0,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.8),
                        blurRadius: 60,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Crown ──
              Positioned(
                right: -8, top: 68,
                child: Container(
                  width: 6, height: 36,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [
                      Color(0xFF3A3A3C), Color(0xFF5A5A5C), Color(0xFF3A3A3C),
                    ]),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),

              // ── Side button ──
              Positioned(
                right: -7, top: 112,
                child: Container(
                  width: 5, height: 18,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [
                      Color(0xFF3A3A3C), Color(0xFF5A5A5C), Color(0xFF3A3A3C),
                    ]),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // ── Màn hình + GestureDetector ──
              Positioned(
                top: 10, left: 10, right: 10, bottom: 10,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: GestureDetector(
                    onHorizontalDragStart: _onDragStart,
                    onHorizontalDragEnd: _onDragEnd,
                    child: Stack(
                      children: [

                        // ── Nội dung slide (animate chuyển màu nền) ──
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 350),
                          transitionBuilder: (child, anim) => SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(1, 0),
                              end: Offset.zero,
                            ).animate(CurvedAnimation(
                              parent: anim,
                              curve: Curves.easeInOut,
                            )),
                            child: child,
                          ),
                          child: _WatchSlide(
                            key: ValueKey(_current),
                            data: _slides[_current],
                          ),
                        ),

                        // ── Dots ──
                        Positioned(
                          bottom: 6, left: 0, right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(_slides.length, (i) {
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 2),
                                width: i == _current ? 14 : 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: Colors.white
                                      .withOpacity(i == _current ? 1.0 : 0.3),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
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

// ═══════════════════════════════════════════════════════════════════
// SLIDE WIDGET
// ═══════════════════════════════════════════════════════════════════

class _WatchSlide extends StatelessWidget {
  final SlideData data;
  const _WatchSlide({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: data.bgColor,
      padding: const EdgeInsets.fromLTRB(9, 9, 9, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ── Header ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.day,
                    style: const TextStyle(
                      color: Colors.white, fontSize: 12,
                      fontWeight: FontWeight.w500)),
                  const SizedBox(height: 3),
                  Text(data.date,
                    style: const TextStyle(
                      color: Colors.white70, fontSize: 12,
                      fontWeight: FontWeight.w400)),
                ],
              ),
              SvgPicture.asset(data.topIcon, width: 36, height: 36),
            ],
          ),

          const SizedBox(height: 4),

          // ── City ──
          Center(
            child: Text(data.city,
              style: const TextStyle(
                color: Colors.white, fontSize: 18,
                fontWeight: FontWeight.w500)),
          ),

          // ── Nhiệt độ ──
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.temperature,
                  style: const TextStyle(
                    color: Colors.white, fontSize: 50,
                    fontWeight: FontWeight.w700, height: 1.0)),
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text('°',
                    style: TextStyle(
                      color: Colors.white, fontSize: 22,
                      fontWeight: FontWeight.w300)),
                ),
              ],
            ),
          ),

          const Spacer(),

          // ── Divider ──
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 6),

          // ── Time slots ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (i) => Column(
              children: [
                Text(_labels[i],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 9, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                SvgPicture.asset(data.timeIcons[i], width: 22, height: 22),
              ],
            )),
          ),

          const SizedBox(height: 14), // chỗ cho dots
        ],
      ),
    );
  }
}