import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// PAINTERS: MAP & RIPPLES
// ---------------------------------------------------------------------------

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
      ..color = color.withOpacity((1.0 - progress) * 0.5)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, progress * 150, paint);
  }

  @override
  bool shouldRepaint(RipplePainter oldDelegate) =>
      oldDelegate.progress1 != progress1 || oldDelegate.progress2 != progress2;
}

class MapBackground extends StatefulWidget {
  const MapBackground({super.key});

  @override
  State<MapBackground> createState() => _MapBackgroundState();
}

class _MapBackgroundState extends State<MapBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // We use CustomPaint to draw the "SVG" like shapes manually
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: MapVectorPainter(pulseValue: _pulseController.value),
        );
      },
    );
  }
}

class MapVectorPainter extends CustomPainter {
  final double pulseValue;

  // Colors
  static const Color bgLand = Color(0xFFF0F3F7);
  static const Color bgWater = Color(0xFFAADAFF);
  static const Color roadColor = Colors.white;
  static const Color territoryRed = Color(0xFFEA4335);
  static const Color territoryGreen = Color(0xFF34A853);
  static const Color territoryBlue = Color(0xFF4285F4);

  MapVectorPainter({required this.pulseValue});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Background Land
    canvas.drawColor(bgLand, BlendMode.src);

    // 2. Water Features (Arbitrary Shapes)
    final waterPaint = Paint()..color = bgWater;
    final waterPath = Path();
    waterPath.moveTo(-50, h * 0.6);
    waterPath.quadraticBezierTo(w * 0.2, h * 0.5, w * 0.4, h * 0.7);
    waterPath.quadraticBezierTo(w * 0.8, h * 0.8, w + 50, h * 0.6);
    waterPath.lineTo(w + 50, h + 50);
    waterPath.lineTo(-50, h + 50);
    waterPath.close();
    canvas.drawPath(waterPath, waterPaint);

    // 3. Roads (White Lines)
    final roadPaint = Paint()
      ..color = roadColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final roadPath = Path();
    // Main Road 1
    roadPath.moveTo(w * 0.1, -50);
    roadPath.lineTo(w * 0.2, h + 50);
    // Main Road 2
    roadPath.moveTo(-50, h * 0.3);
    roadPath.lineTo(w + 50, h * 0.2);
    // Main Road 3
    roadPath.moveTo(w * 0.5, -50);
    roadPath.lineTo(w * 0.45, h + 50);
    // Main Road 4
    roadPath.moveTo(w * 0.8, -50);
    roadPath.lineTo(w * 0.85, h + 50);

    canvas.drawPath(roadPath, roadPaint);

    // Secondary Roads (Thinner)
    roadPaint.strokeWidth = 8;
    final secRoadPath = Path();
    secRoadPath.moveTo(w * 0.2, h * 0.5);
    secRoadPath.lineTo(w * 0.45, h * 0.4);
    canvas.drawPath(secRoadPath, roadPaint);

    // 4. Territories
    _drawTerritory(
      canvas,
      path: Path()
        ..moveTo(w * 0.2, h * 0.3)
        ..lineTo(w * 0.4, h * 0.28)
        ..lineTo(w * 0.45, h * 0.55)
        ..lineTo(w * 0.22, h * 0.6)
        ..close(),
      color: territoryRed,
      pulse: pulseValue,
    );

    _drawTerritory(
      canvas,
      path: Path()
        ..moveTo(w * 0.55, h * 0.1)
        ..lineTo(w * 0.75, h * 0.08)
        ..lineTo(w * 0.8, h * 0.4)
        ..lineTo(w * 0.6, h * 0.45)
        ..close(),
      color: territoryGreen,
      pulse: 0.0, // No pulse
    );

    _drawTerritory(
      canvas,
      path: Path()
        ..moveTo(w * 0.5, h * 0.65)
        ..lineTo(w * 0.75, h * 0.62)
        ..lineTo(w * 0.82, h * 0.9)
        ..lineTo(w * 0.52, h * 0.95)
        ..close(),
      color: territoryBlue,
      pulse: pulseValue, // Pulse
    );

    // 5. Avatars / Pins
    // Blue User Pin
    _drawPin(canvas, Offset(w * 0.65, h * 0.8), territoryBlue, "YOU");

    // Red Rival Pin
    _drawPin(canvas, Offset(w * 0.3, h * 0.45), territoryRed, "RIVAL");
  }

  void _drawTerritory(
    Canvas canvas, {
    required Path path,
    required Color color,
    double pulse = 0.0,
  }) {
    // Fill opacity changes with pulse
    final fillPaint = Paint()
      ..color = color.withOpacity(.2 + (pulse * 0.2))
      ..style = PaintingStyle.fill;

    // Stroke width changes with pulse
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0 + (pulse * 2.0)
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  void _drawPin(Canvas canvas, Offset center, Color color, String label) {
    // Outer white ring
    canvas.drawCircle(center, 14, Paint()..color = Colors.white);
    // Colored ring
    canvas.drawCircle(
      center,
      14,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    // Inner dot
    canvas.drawCircle(center, 6, Paint()..color = color);

    // Label Box
    final textSpan = TextSpan(
      text: label,
      style: const TextStyle(
        color: Color(0xFF444444),
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    final boxRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center.translate(0, -27), width: 50, height: 18),
      const Radius.circular(10),
    );

    canvas.drawRRect(boxRect, Paint()..color = Colors.white);
    // Shadow for box
    canvas.drawRRect(
      boxRect,
      Paint()
        ..color = Colors.black.withOpacity(.1)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );

    textPainter.paint(canvas, center.translate(-textPainter.width / 2, -34));
  }

  @override
  bool shouldRepaint(MapVectorPainter oldDelegate) =>
      oldDelegate.pulseValue != pulseValue;
}
