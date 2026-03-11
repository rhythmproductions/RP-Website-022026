import 'package:flutter/material.dart';
import '../utils/colors.dart';

/// Vertical scrolling altitude tape (right column).
class AltitudeTape extends StatelessWidget {
  final int altitude;
  final String unit;

  const AltitudeTape({
    super.key,
    required this.altitude,
    this.unit = 'ft',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: RP1Colors.tapeBackground,
      child: Stack(
        children: [
          // Left border
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(width: 1, color: RP1Colors.borderLight),
          ),
          // Scrolling tape
          ClipRect(
            child: CustomPaint(
              size: Size.infinite,
              painter: _AltitudeTapePainter(value: altitude.toDouble()),
            ),
          ),
          // Current value box (centered)
          Center(
            child: Container(
              width: 66,
              padding: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    altitude.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    unit,
                    style: TextStyle(
                      color: RP1Colors.tickMajor,
                      fontSize: 9,
                      height: 1.2,
                    ),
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

class _AltitudeTapePainter extends CustomPainter {
  final double value;

  _AltitudeTapePainter({required this.value});

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    // Show ±400 ft range, with ticks every 100 ft
    final pixelsPerUnit = size.height / 800;

    final minorTickPaint = Paint()
      ..color = RP1Colors.tickMinor
      ..strokeWidth = 1;
    final majorTickPaint = Paint()
      ..color = RP1Colors.tickMajor
      ..strokeWidth = 1;

    final labelStyle = TextStyle(
      color: RP1Colors.secondaryText,
      fontSize: 10,
    );

    // Round to nearest 20 for range
    final int minVal = ((value - 400) / 20).floor() * 20;
    final int maxVal = ((value + 400) / 20).ceil() * 20;

    for (int v = minVal; v <= maxVal; v += 20) {
      final y = centerY - (v - value) * pixelsPerUnit;

      if (v % 200 == 0) {
        // Major tick on left edge
        canvas.drawLine(
          Offset(0, y),
          Offset(14, y),
          majorTickPaint,
        );
        // Label
        final tp = TextPainter(
          text: TextSpan(text: v.toString(), style: labelStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(16, y - tp.height / 2));
      } else if (v % 100 == 0) {
        // Minor tick
        canvas.drawLine(
          Offset(0, y),
          Offset(8, y),
          minorTickPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AltitudeTapePainter old) => old.value != value;
}
