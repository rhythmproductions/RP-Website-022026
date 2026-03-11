import 'package:flutter/material.dart';
import '../utils/colors.dart';

/// Scrolling heading tape with fixed lubber line and heading box.
class HeadingTape extends StatelessWidget {
  final int heading;

  const HeadingTape({super.key, required this.heading});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: RP1Colors.barBackground,
      child: ClipRect(
        child: Stack(
          children: [
            // Scrolling tape
            CustomPaint(
              size: Size.infinite,
              painter: _HeadingTapePainter(heading: heading),
            ),
            // Fixed lubber line triangle (top center)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: CustomPaint(
                  size: const Size(7, 9),
                  painter: _LubberTrianglePainter(),
                ),
              ),
            ),
            // Fixed heading box (bottom center)
            Positioned(
              bottom: 2,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Text(
                    heading.toString().padLeft(3, '0'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeadingTapePainter extends CustomPainter {
  final int heading;

  _HeadingTapePainter({required this.heading});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final pixelsPerDegree = size.width / 60; // Show ~60 degrees across

    final minorTickPaint = Paint()
      ..color = RP1Colors.tickMinor
      ..strokeWidth = 1;
    final majorTickPaint = Paint()
      ..color = RP1Colors.tickMajor
      ..strokeWidth = 1;

    final labelStyle = TextStyle(
      color: Colors.white,
      fontSize: 11,
    );

    // Draw ticks from heading-35 to heading+35
    for (int deg = heading - 35; deg <= heading + 35; deg++) {
      int normalizedDeg = deg % 360;
      if (normalizedDeg < 0) normalizedDeg += 360;

      final x = centerX + (deg - heading) * pixelsPerDegree;

      if (normalizedDeg % 10 == 0) {
        // Major tick
        canvas.drawLine(
          Offset(x, 0),
          Offset(x, 12),
          majorTickPaint,
        );
        // Label
        final label = normalizedDeg.toString().padLeft(3, '0');
        final tp = TextPainter(
          text: TextSpan(text: label, style: labelStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(x - tp.width / 2, 13));
      } else if (normalizedDeg % 5 == 0) {
        // Minor tick
        canvas.drawLine(
          Offset(x, 0),
          Offset(x, 8),
          minorTickPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HeadingTapePainter old) => old.heading != heading;
}

class _LubberTrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
