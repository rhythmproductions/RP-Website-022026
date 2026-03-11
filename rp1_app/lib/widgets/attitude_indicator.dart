import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../services/serial_service.dart' show DeviceConnectionState;

/// Full attitude indicator with horizon, pitch ladder, bank arc, and aircraft symbol.
class AttitudeIndicator extends StatelessWidget {
  final double roll; // degrees, positive = right bank
  final double pitch; // degrees, positive = nose up
  final double gLoad;
  final DeviceConnectionState connectionState;

  const AttitudeIndicator({
    super.key,
    required this.roll,
    required this.pitch,
    required this.gLoad,
    this.connectionState = DeviceConnectionState.connected,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main AI with CustomPainter
        ClipRect(
          child: CustomPaint(
            size: Size.infinite,
            painter: _AttitudeIndicatorPainter(
              roll: roll,
              pitch: pitch,
            ),
          ),
        ),
        // Fixed aircraft symbol
        Center(
          child: CustomPaint(
            size: const Size(80, 20),
            painter: _AircraftSymbolPainter(),
          ),
        ),
        // Bank angle arc and pointer at top
        Positioned(
          top: 10,
          left: 0,
          right: 0,
          child: Center(
            child: CustomPaint(
              size: const Size(200, 60),
              painter: _BankArcPainter(roll: roll),
            ),
          ),
        ),
        // Pitch overlay (bottom-left)
        Positioned(
          bottom: 8,
          left: 12,
          child: Text(
            'PITCH ${pitch >= 0 ? "+" : ""}${pitch.toStringAsFixed(1)}°',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 11,
            ),
          ),
        ),
        // G-load overlay (bottom-right)
        Positioned(
          bottom: 8,
          right: 12,
          child: Text(
            'G ${gLoad.toStringAsFixed(1)}',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ),
        // Connection warning banners
        if (connectionState == DeviceConnectionState.disconnected)
          _buildWarningBanner(
            '⚠ NO DEVICE CONNECTED',
            'Connect RP-1 via USB-C cable',
            RP1Colors.alertRed,
          ),
        if (connectionState == DeviceConnectionState.timeout)
          _buildWarningBanner(
            '⚠ DATA TIMEOUT',
            'No data received',
            RP1Colors.warningYellow,
          ),
      ],
    );
  }

  Widget _buildWarningBanner(String title, String subtitle, Color color) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                color: color.withOpacity(0.8),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttitudeIndicatorPainter extends CustomPainter {
  final double roll;
  final double pitch;

  _AttitudeIndicatorPainter({required this.roll, required this.pitch});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final rollRad = roll * pi / 180;
    final pitchPixelsPerDeg = size.height / 40; // 40 degrees visible vertically

    canvas.save();

    // Translate and rotate for attitude
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-rollRad);

    final horizonY = pitch * pitchPixelsPerDeg;

    // Sky gradient
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [RP1Colors.skyTop, RP1Colors.skyBottom],
      ).createShader(Rect.fromLTWH(-size.width, -size.height * 2 + horizonY, size.width * 3, size.height * 2));
    canvas.drawRect(
      Rect.fromLTWH(-size.width, -size.height * 2 + horizonY, size.width * 3, size.height * 2),
      skyPaint,
    );

    // Ground gradient
    final groundPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [RP1Colors.groundTop, RP1Colors.groundBottom],
      ).createShader(Rect.fromLTWH(-size.width, horizonY, size.width * 3, size.height * 2));
    canvas.drawRect(
      Rect.fromLTWH(-size.width, horizonY, size.width * 3, size.height * 2),
      groundPaint,
    );

    // Horizon line
    final horizonPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(-size.width, horizonY),
      Offset(size.width * 2, horizonY),
      horizonPaint,
    );

    // Pitch ladder lines
    _drawPitchLadder(canvas, size, horizonY, pitchPixelsPerDeg);

    canvas.restore();
  }

  void _drawPitchLadder(Canvas canvas, Size size, double horizonY, double pxPerDeg) {
    // Major pitch lines: ±5, ±10, ±15, ±20
    final pitchAngles = [2.5, 5.0, 7.5, 10.0, 12.5, 15.0, 17.5, 20.0];

    for (final angle in pitchAngles) {
      for (final sign in [-1, 1]) {
        final deg = angle * sign;
        final y = horizonY - deg * pxPerDeg;

        double lineWidth;
        double opacity;
        bool showLabel;

        if (angle == 2.5 || angle == 7.5 || angle == 12.5 || angle == 17.5) {
          // Half-lines
          lineWidth = 30;
          opacity = 0.4;
          showLabel = false;
        } else if (angle <= 10) {
          lineWidth = 60;
          opacity = 0.7;
          showLabel = true;
        } else {
          lineWidth = 80;
          opacity = 0.8;
          showLabel = true;
        }

        final linePaint = Paint()
          ..color = Colors.white.withOpacity(opacity)
          ..strokeWidth = 1;

        // Draw line centered
        canvas.drawLine(
          Offset(-lineWidth / 2, y),
          Offset(lineWidth / 2, y),
          linePaint,
        );

        if (showLabel) {
          final label = '${deg > 0 ? "" : "-"}${angle.toInt()}';
          final style = TextStyle(
            color: Colors.white.withOpacity(opacity),
            fontSize: 10,
          );
          final tpLeft = TextPainter(
            text: TextSpan(text: label, style: style),
            textDirection: TextDirection.ltr,
          )..layout();
          tpLeft.paint(canvas, Offset(-lineWidth / 2 - tpLeft.width - 4, y - tpLeft.height / 2));

          final tpRight = TextPainter(
            text: TextSpan(text: label, style: style),
            textDirection: TextDirection.ltr,
          )..layout();
          tpRight.paint(canvas, Offset(lineWidth / 2 + 4, y - tpRight.height / 2));
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AttitudeIndicatorPainter old) =>
      old.roll != roll || old.pitch != pitch;
}

class _AircraftSymbolPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Left wing
    canvas.drawLine(Offset(cx - 35, cy), Offset(cx - 8, cy), paint);
    // Right wing
    canvas.drawLine(Offset(cx + 8, cy), Offset(cx + 35, cy), paint);
    // Center dot
    canvas.drawCircle(Offset(cx, cy), 3, Paint()..color = Colors.white);
    // Tail fin
    canvas.drawLine(Offset(cx, cy + 2), Offset(cx, cy + 10), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BankArcPainter extends CustomPainter {
  final double roll;

  _BankArcPainter({required this.roll});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height + 40; // Arc center below visible area
    const radius = 90.0;
    final rollRad = roll * pi / 180;

    // Draw arc
    final arcPaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: radius),
      -pi - 0.5 * pi - pi / 3,
      2 * pi / 3,
      false,
      arcPaint,
    );

    // Bank angle ticks (rotate with roll)
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(-rollRad);

    final bankAngles = {
      10: 10.0,
      20: 10.0,
      30: 14.0,
      45: 14.0,
      60: 14.0,
    };

    for (final entry in bankAngles.entries) {
      for (final sign in [-1, 1]) {
        final angle = entry.key * sign;
        final tickLen = entry.value;
        final opacity = entry.value > 12 ? 0.8 : 0.5;
        final rad = angle * pi / 180;

        final tickPaint = Paint()
          ..color = Colors.white.withOpacity(opacity)
          ..strokeWidth = 1.5;

        final outerX = radius * sin(rad);
        final outerY = -radius * cos(rad);
        final innerX = (radius - tickLen) * sin(rad);
        final innerY = -(radius - tickLen) * cos(rad);

        canvas.drawLine(Offset(outerX, outerY), Offset(innerX, innerY), tickPaint);
      }
    }

    canvas.restore();

    // Fixed bank pointer triangle (does not rotate)
    final pointerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final pointerPath = Path()
      ..moveTo(cx, cy - radius + 2)
      ..lineTo(cx - 5, cy - radius - 6)
      ..lineTo(cx + 5, cy - radius - 6)
      ..close();
    canvas.drawPath(pointerPath, pointerPaint);
  }

  @override
  bool shouldRepaint(covariant _BankArcPainter old) => old.roll != roll;
}
