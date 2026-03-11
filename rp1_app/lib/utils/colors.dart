import 'package:flutter/material.dart';

/// RP-1 colour reference from specification.
class RP1Colors {
  RP1Colors._();

  static const Color screenBackground = Color(0xFF0A0A0A);
  static const Color barBackground = Color(0xFF111111);
  static const Color tapeBackground = Color(0xFF0D0D0D);

  // Sky gradient
  static const Color skyTop = Color(0xFF0D3D6B);
  static const Color skyBottom = Color(0xFF1A6EB5);

  // Ground gradient
  static const Color groundTop = Color(0xFF6B3A1F);
  static const Color groundBottom = Color(0xFF4A2810);

  // Horizon
  static const Color horizonLine = Color(0xFFFFFFFF);

  // Status colors
  static const Color activeGreen = Color(0xFF00CC44);
  static const Color warningYellow = Color(0xFFFFCC00);
  static const Color alertRed = Color(0xFFFF3333);
  static const Color vsiClimbing = Color(0xFF00CC44);
  static const Color vsiDescending = Color(0xFFFF6644);

  // Text colors
  static const Color instrumentText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xFFAAAAAA);
  static const Color labelText = Color(0xFF666666);
  static const Color inactiveText = Color(0xFF555555);

  // Borders
  static const Color borderLight = Color(0xFF222222);
  static const Color borderMedium = Color(0xFF333333);
  static const Color borderDark = Color(0xFF444444);
  static const Color borderSubtle = Color(0xFF1A1A1A);

  // Timer
  static const Color timerBackground = Color(0xFF1A2A1A);
  static const Color timerBorderActive = Color(0xFF00CC44);
  static const Color timerBorderStopped = Color(0xFFFFCC00);

  // Misc
  static const Color tickMinor = Color(0xFF444444);
  static const Color tickMajor = Color(0xFF888888);
  static const Color gearIcon = Color(0xFF888888);
  static const Color statusBarBg = Color(0xFF0A0A0A);
  static const Color bottomSectionBg = Color(0xFF0F0F0F);

  /// Get satellite indicator color based on fix quality and sat count.
  static Color satColor(int gpsFix, int gpsSats) {
    if (gpsFix < 2 || gpsSats <= 3) return alertRed;
    if (gpsFix < 3 || gpsSats <= 5) return warningYellow;
    return activeGreen;
  }

  /// Get VSI color based on value.
  static Color vsiColor(int vsi) {
    if (vsi > 50) return vsiClimbing;
    if (vsi < -50) return vsiDescending;
    return instrumentText;
  }

  /// Get G-load color.
  static Color gLoadColor(double gLoad) {
    if (gLoad > 3.0) return alertRed;
    if (gLoad > 2.0) return warningYellow;
    return instrumentText;
  }

  /// Get battery color.
  static Color batteryColor(int pct) {
    if (pct < 20) return alertRed;
    if (pct <= 50) return warningYellow;
    return activeGreen;
  }
}
