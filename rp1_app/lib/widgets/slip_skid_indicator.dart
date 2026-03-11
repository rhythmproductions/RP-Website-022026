import 'package:flutter/material.dart';
import '../utils/colors.dart';

/// Slip/Skid inclinometer with ball-in-tube display and 2-minute turn markers.
class SlipSkidIndicator extends StatelessWidget {
  final double slip; // -1.0 to +1.0

  const SlipSkidIndicator({super.key, required this.slip});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label
        Text(
          'SLIP / SKID',
          style: TextStyle(
            color: RP1Colors.labelText,
            fontSize: 9,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 3),
        // Tube with ball and markers
        SizedBox(
          width: 200,
          height: 34, // tube + marker overhang
          child: CustomPaint(
            size: const Size(200, 34),
            painter: _SlipSkidPainter(slip: slip),
          ),
        ),
        const SizedBox(height: 2),
        // Sub-label
        Text(
          '◄ 2-MIN TURN ►',
          style: TextStyle(
            color: RP1Colors.inactiveText,
            fontSize: 8,
          ),
        ),
      ],
    );
  }
}

class _SlipSkidPainter extends CustomPainter {
  final double slip;

  _SlipSkidPainter({required this.slip});

  @override
  void paint(Canvas canvas, Size size) {
    const tubeWidth = 200.0;
    const tubeHeight = 22.0;
    const tubeTop = 6.0;
    const tubeLeft = 0.0;
    const tubeRadius = 11.0;

    // Tube background
    final tubeRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(tubeLeft, tubeTop, tubeWidth, tubeHeight),
      const Radius.circular(tubeRadius),
    );

    // Tube fill with subtle gradient
    final tubePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF0A0A0A), Color(0xFF1A1A1A), Color(0xFF0A0A0A)],
      ).createShader(Rect.fromLTWH(tubeLeft, tubeTop, tubeWidth, tubeHeight));
    canvas.drawRRect(tubeRect, tubePaint);

    // Tube border
    final borderPaint = Paint()
      ..color = const Color(0xFF555555)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(tubeRect, borderPaint);

    // Center reference line
    final centerX = tubeLeft + tubeWidth / 2;
    final centerLinePaint = Paint()
      ..color = Colors.white.withOpacity(0.25)
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(centerX, tubeTop),
      Offset(centerX, tubeTop + tubeHeight),
      centerLinePaint,
    );

    // 2-minute turn markers (yellow bars)
    final markerPaint = Paint()
      ..color = RP1Colors.warningYellow
      ..strokeWidth = 2.5;
    final dotPaint = Paint()..color = RP1Colors.warningYellow;

    final leftMarkerX = centerX - 28;
    final rightMarkerX = centerX + 26;

    for (final mx in [leftMarkerX, rightMarkerX]) {
      // Vertical bar extending above and below tube
      canvas.drawLine(
        Offset(mx, tubeTop - 4),
        Offset(mx, tubeTop + tubeHeight + 4),
        markerPaint,
      );
      // Dot caps
      canvas.drawCircle(Offset(mx, tubeTop - 4), 2.5, dotPaint);
      canvas.drawCircle(Offset(mx, tubeTop + tubeHeight + 4), 2.5, dotPaint);
    }

    // Ball
    // Map slip (-1 to +1) to ball position within tube
    // Ball at center when slip=0, hits 2-min markers at ~±0.25
    final ballCenterX = centerX + (slip * tubeWidth * 0.4).clamp(-tubeWidth / 2 + 12, tubeWidth / 2 - 12);
    const ballW = 20.0;
    const ballH = 18.0;
    final ballCenterY = tubeTop + tubeHeight / 2;

    final ballPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        radius: 0.8,
        colors: [Colors.white, const Color(0xFFAAAAAA)],
      ).createShader(Rect.fromCenter(
        center: Offset(ballCenterX, ballCenterY),
        width: ballW,
        height: ballH,
      ));

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(ballCenterX, ballCenterY),
        width: ballW,
        height: ballH,
      ),
      ballPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SlipSkidPainter old) => old.slip != slip;
}
