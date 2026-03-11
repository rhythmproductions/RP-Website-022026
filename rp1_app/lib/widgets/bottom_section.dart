import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../models/flight_data.dart';
import '../models/app_settings.dart';
import '../providers/flight_data_provider.dart';
import 'slip_skid_indicator.dart';
import 'flight_timer.dart';

/// Bottom section of the main display: readouts, slip/skid, timer, and status bar.
class BottomSection extends StatelessWidget {
  final FlightData data;
  final int smoothedVsi;
  final AppSettings settings;
  final TimerState timerState;
  final Duration timerDuration;
  final VoidCallback onTimerTap;
  final VoidCallback onTimerLongPress;
  final VoidCallback onQnhTap;

  const BottomSection({
    super.key,
    required this.data,
    required this.smoothedVsi,
    required this.settings,
    required this.timerState,
    required this.timerDuration,
    required this.onTimerTap,
    required this.onTimerLongPress,
    required this.onQnhTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: RP1Colors.bottomSectionBg,
        border: const Border(
          top: BorderSide(color: RP1Colors.borderLight, width: 1),
        ),
      ),
      child: Row(
        children: [
          // Left + Center columns (rows 1 and 2)
          Expanded(
            child: Column(
              children: [
                // Row 1: Readouts (left) + Slip/Skid (center)
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: RP1Colors.borderSubtle, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        // Left readouts
                        _buildReadouts(),
                        // Center slip/skid
                        Expanded(
                          child: Center(
                            child: SlipSkidIndicator(slip: data.slip),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Row 2: Status bar
                _buildStatusBar(),
              ],
            ),
          ),
          // Right: Flight Timer (full height)
          Container(
            width: 180,
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: RP1Colors.borderSubtle, width: 1),
              ),
            ),
            padding: const EdgeInsets.all(6),
            child: FlightTimerWidget(
              timerState: timerState,
              duration: timerDuration,
              onTap: onTimerTap,
              onLongPress: onTimerLongPress,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadouts() {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // VSI
          _buildReadout(
            'VSI',
            '${smoothedVsi >= 0 ? "+" : ""}$smoothedVsi',
            'fpm',
            RP1Colors.vsiColor(smoothedVsi),
          ),
          const SizedBox(width: 16),
          // G-LOAD
          _buildReadout(
            'G-LOAD',
            data.gLoad.toStringAsFixed(1),
            '',
            RP1Colors.gLoadColor(data.gLoad),
          ),
          const SizedBox(width: 16),
          // AGL
          _buildReadout(
            'AGL',
            '— — —',
            'ft',
            RP1Colors.inactiveText,
          ),
        ],
      ),
    );
  }

  Widget _buildReadout(String label, String value, String unit, Color valueColor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: RP1Colors.labelText,
            fontSize: 9,
            letterSpacing: 0.5,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: TextStyle(
                color: valueColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            if (unit.isNotEmpty) ...[
              const SizedBox(width: 3),
              Text(
                unit,
                style: TextStyle(
                  color: RP1Colors.tickMajor,
                  fontSize: 10,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBar() {
    return Container(
      height: 28,
      color: RP1Colors.statusBarBg,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: Row(
        children: [
          // QNH box (tappable)
          GestureDetector(
            onTap: onQnhTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: RP1Colors.barBackground,
                border: Border.all(color: RP1Colors.borderDark, width: 1),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'QNH ',
                    style: TextStyle(color: RP1Colors.labelText, fontSize: 10),
                  ),
                  Text(
                    settings.qnhDisplay,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    ' ${settings.baroUnitLabel} ',
                    style: TextStyle(color: RP1Colors.tickMajor, fontSize: 10),
                  ),
                  Text(
                    '▲▼',
                    style: TextStyle(color: RP1Colors.inactiveText, fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          // Battery indicator
          _buildBatteryIndicator(),
          const SizedBox(width: 14),
          // Mag mode indicator
          _buildMagIndicator(),
        ],
      ),
    );
  }

  Widget _buildBatteryIndicator() {
    final color = RP1Colors.batteryColor(data.batteryPct);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'BAT ',
          style: TextStyle(color: RP1Colors.labelText, fontSize: 10),
        ),
        // Mini progress bar
        Container(
          width: 28,
          height: 10,
          decoration: BoxDecoration(
            color: RP1Colors.borderSubtle,
            border: Border.all(color: RP1Colors.borderDark, width: 1),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: data.batteryPct / 100.0,
            child: Container(color: color),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '${data.batteryPct}%',
          style: TextStyle(
            color: color,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildMagIndicator() {
    final isMag = data.magMode == 1;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderMedium, width: 1),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        isMag ? 'MAG ✓' : 'GYRO',
        style: TextStyle(
          color: isMag ? Colors.white : RP1Colors.warningYellow,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
