import 'dart:async';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _splashController;

  double splashOpacity = 1.0;

  @override
  void initState() {
    super.initState();

    // 1. Background Map Animation (Continuous Float)

    // 2. Splash Sequence Controller
    _splashController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _startSequence();
  }

  void _startSequence() async {
    // Start splash animations
    _splashController.forward();

    // Wait for splash to finish visually
    await Future.delayed(const Duration(seconds: 3));

   
    await Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  void dispose() {
    _splashController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedOpacity(
            opacity: splashOpacity,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            child: SplashOverlay(controller: _splashController),
          ),
        ],
      ),
    );
  }
}

class SplashOverlay extends StatelessWidget {
  final AnimationController controller;

  const SplashOverlay({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    // Pin Drop Animation
    final pinAnim = Tween<double>(begin: -500, end: 0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.25, curve: Curves.bounceOut),
      ),
    );

    // Ripple Animations
    final ripple1 = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.2, 0.7, curve: Curves.easeOut),
    );
    final ripple2 = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.35, 0.85, curve: Curves.easeOut),
    );

    // Text Slide Up
    final textSlide = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.25, 0.5, curve: Curves.easeOut),
      ),
    );
    final textOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.25, 0.4, curve: Curves.easeIn),
      ),
    );

    return Container(
      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ripples
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              return CustomPaint(
                painter: RipplePainter(ripple1.value, ripple2.value),
                size: const Size(400, 400),
              );
            },
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pin
              AnimatedBuilder(
                animation: pinAnim,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, pinAnim.value),
                    child: const Icon(
                      Icons.location_on,
                      size: 80,
                      color: Color(0xFF4285F4), // Primary Blue
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // Text
              AnimatedBuilder(
                animation: textSlide,
                builder: (context, child) {
                  return Opacity(
                    opacity: textOpacity.value,
                    child: Transform.translate(
                      offset: Offset(0, textSlide.value),
                      child: Column(
                        children: [
                          RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                                height: 1.0,
                              ),
                              children: [
                                TextSpan(text: "RUN"),
                                TextSpan(
                                  text: "LOYAL",
                                  style: TextStyle(color: Color(0xFF4285F4)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "MAP YOUR DOMAIN",
                            style: TextStyle(
                              fontSize: 12,
                              letterSpacing: 4.0,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RipplePainter extends CustomPainter {
  final double progress1;
  final double progress2;
  final Color color = const Color(0xFF4285F4);

  RipplePainter(this.progress1, this.progress2);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    if (progress1 > 0 && progress1 < 1) {
      _drawRipple(canvas, center, progress1);
    }
    if (progress2 > 0 && progress2 < 1) {
      _drawRipple(canvas, center, progress2);
    }
  }

  void _drawRipple(Canvas canvas, Offset center, double progress) {
    final paint = Paint()
      ..color = color.withValues(alpha: (1.0 - progress) * 0.5)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, progress * 150, paint);
  }

  @override
  bool shouldRepaint(RipplePainter oldDelegate) =>
      oldDelegate.progress1 != progress1 || oldDelegate.progress2 != progress2;
}
