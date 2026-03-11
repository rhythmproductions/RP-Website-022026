import 'package:flutter/material.dart';
import '../utils/colors.dart';

/// Vertical scrolling airspeed indicator tape (left column).
class AirspeedTape extends StatelessWidget {
  final double airspeed;
  final String unit;
  final bool isGps; // true if showing GPS groundspeed (no pitot)

  const AirspeedTape({
    super.key,
    required this.airspeed,
    this.unit = 'kts',
    this.isGps = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: RP1Colors.tapeBackground,
      child: Stack(
        children: [
          // Scrolling tape
          ClipRect(
            child: CustomPaint(
              size: Size.infinite,
              painter: _AirspeedTapePainter(value: airspeed),
            ),
          ),
          // Right border
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(width: 1, color: RP1Colors.borderLight),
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
                    airspeed.round().toString(),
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
                  if (isGps)
                    Text(
                      'GS',
                      style: TextStyle(
                        color: RP1Colors.labelText,
                        fontSize: 8,
                        height: 1.1,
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

class _AirspeedTapePainter extends CustomPainter {
  final double value;

  _AirspeedTapePainter({required this.value});

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final pixelsPerUnit = size.height / 80; // ±40 units visible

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

    final int minVal = (value - 40).floor();
    final int maxVal = (value + 40).ceil();

    for (int v = minVal; v <= maxVal; v++) {
      if (v < 0) continue;
      final y = centerY - (v - value) * pixelsPerUnit;

      if (v % 10 == 0) {
        // Major tick on right edge
        canvas.drawLine(
          Offset(size.width - 14, y),
          Offset(size.width, y),
          majorTickPaint,
        );
        // Label
        final tp = TextPainter(
          text: TextSpan(text: v.toString(), style: labelStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(size.width - 16 - tp.width, y - tp.height / 2));
      } else if (v % 5 == 0) {
        // Minor tick
        canvas.drawLine(
          Offset(size.width - 8, y),
          Offset(size.width, y),
          minorTickPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AirspeedTapePainter old) => old.value != value;
}
