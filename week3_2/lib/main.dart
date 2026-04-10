import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Splash Animation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFF2b2b2b)),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _textController;

  late Animation<double> _logoY;
  late Animation<double> _logoScale;
  late Animation<double> _logoX;
  late Animation<double> _shadowOpacity;
  late Animation<double> _shadowScale;
  late Animation<double> _textOpacity;

  int _visibleChars = 0;
  final String _fullText = 'COMPANY NAME';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimation();
  }

  void _setupAnimations() {
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    _logoY = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 15),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 0.55,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.55,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 25,
      ),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 10),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 30),
    ]).animate(_mainController);

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 15),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.85,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: TweenSequence([
          TweenSequenceItem(
            tween: Tween(
              begin: 0.85,
              end: 1.15,
            ).chain(CurveTween(curve: Curves.easeOut)),
            weight: 40,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: 1.15,
              end: 1.0,
            ).chain(CurveTween(curve: Curves.easeInOut)),
            weight: 60,
          ),
        ]),
        weight: 25,
      ),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 40),
    ]).animate(_mainController);

    _logoX = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 60),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: -1.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
      TweenSequenceItem(tween: ConstantTween(-1.0), weight: 20),
    ]).animate(_mainController);

    _shadowOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 15),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 0.8,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.8,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 25,
      ),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 40),
    ]).animate(_mainController);

    _shadowScale = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(0.3), weight: 15),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.3,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.3,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 25,
      ),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 40),
    ]).animate(_mainController);

    _textOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 75),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 10,
      ),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 15),
    ]).animate(_mainController);

    _mainController.addListener(() {
      final progress = _mainController.value;
      if (progress >= 0.75) {
        final textProgress = ((progress - 0.75) / 0.25).clamp(0.0, 1.0);
        final chars = (textProgress * _fullText.length).round();
        if (chars != _visibleChars) {
          setState(() => _visibleChars = chars);
        }
      }
    });

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) {
      _mainController.forward();
    }
  }

  void _replay() {
    setState(() => _visibleChars = 0);
    _mainController.reset();
    _startAnimation();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxXOffset = size.width * 0.22;
    final maxYOffset = size.height * 0.28;

    return Scaffold(
      backgroundColor: const Color(0xFF2b2b2b),
      body: AnimatedBuilder(
        animation: _mainController,
        builder: (context, _) {
          final xOffset = _logoX.value * maxXOffset;
          final yOffset = _logoY.value * maxYOffset;

          return Stack(
            children: [
              // ── Shadow oval ─────────────────────────────────────────────
              Positioned(
                left: size.width / 2 - 50,
                top: size.height / 2 + maxYOffset * 0.85,
                child: Opacity(
                  opacity: _shadowOpacity.value,
                  child: Transform.scale(
                    scaleX: _shadowScale.value,
                    scaleY: _shadowScale.value * 0.4,
                    child: Container(
                      width: 100,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.8),
                            blurRadius: 20,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ── Logo (trượt sang trái) ───────────────────────────────────
              Center(
                child: Transform.translate(
                  offset: Offset(xOffset, yOffset),
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: const _LogoBadge(size: 56),
                  ),
                ),
              ),

              // ── Text (luôn nằm chính giữa theo X) ───────────────────────
              if (_visibleChars > 0)
                Center(
                  child: Transform.translate(
                    offset: Offset(0, yOffset), // chỉ dịch theo Y, X = 0
                    child: Opacity(
                      opacity: _textOpacity.value,
                      child: Text(
                        _fullText.substring(0, _visibleChars),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),

              // ── Replay button ────────────────────────────────────────────
              if (_mainController.isCompleted)
                Positioned(
                  bottom: 60,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: _replay,
                      child: AnimatedOpacity(
                        opacity: _mainController.isCompleted ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 500),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3dd668).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: const Color(0xFF3dd668).withOpacity(0.4),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.replay,
                                color: Color(0xFF3dd668),
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Replay',
                                style: TextStyle(
                                  color: Color(0xFF3dd668),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  final double size;
  const _LogoBadge({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF3dd668),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3dd668).withOpacity(0.3),
            blurRadius: 14,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: Size(size * 0.48, size * 0.48),
          painter: _BoltPainter(),
        ),
      ),
    );
  }
}

class _BoltPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1a1a1a)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.62, 0)
      ..lineTo(size.width * 0.18, size.height * 0.52)
      ..lineTo(size.width * 0.48, size.height * 0.52)
      ..lineTo(size.width * 0.38, size.height)
      ..lineTo(size.width * 0.82, size.height * 0.48)
      ..lineTo(size.width * 0.52, size.height * 0.48)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BoltPainter old) => false;
}
