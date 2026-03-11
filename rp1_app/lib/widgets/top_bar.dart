import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../models/flight_data.dart';
import 'heading_tape.dart';

/// Top bar containing groundspeed, heading tape, satellite info, time, and settings gear.
class TopBar extends StatelessWidget {
  final FlightData data;
  final VoidCallback onSettingsTap;

  const TopBar({
    super.key,
    required this.data,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: RP1Colors.barBackground,
      child: Row(
        children: [
          // 1. Groundspeed box
          _buildGroundspeedBox(),
          // 2. Heading tape (fills remaining space)
          Expanded(
            child: HeadingTape(heading: data.heading),
          ),
          // 3. Satellite count
          _buildSatBox(),
          // 4. Time display
          _buildTimeDisplay(),
          // 5. Settings gear
          _buildGearButton(),
        ],
      ),
    );
  }

  Widget _buildGroundspeedBox() {
    final gsText = data.gpsFix >= 2
        ? data.groundspeed.round().toString().padLeft(3, '0')
        : '---';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: RP1Colors.borderMedium, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'GS ',
            style: TextStyle(color: RP1Colors.secondaryText, fontSize: 11),
          ),
          Text(
            gsText,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            ' kt',
            style: TextStyle(color: RP1Colors.secondaryText, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildSatBox() {
    final color = RP1Colors.satColor(data.gpsFix, data.gpsSats);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'SAT ',
            style: TextStyle(color: RP1Colors.labelText, fontSize: 11),
          ),
          Text(
            '${data.gpsSats}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.6),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeDisplay() {
    final hasGpsTime = data.utcTime != null && data.gpsFix >= 3;
    final utcStr = data.utcTime ?? '--:--:--';

    // Calculate local time from UTC if GPS available
    String locStr;
    if (hasGpsTime) {
      try {
        final parts = data.utcTime!.split(':');
        final utcHour = int.parse(parts[0]);
        final utcMin = int.parse(parts[1]);
        final offset = DateTime.now().timeZoneOffset;
        final localHour = (utcHour + offset.inHours) % 24;
        locStr = '${localHour.toString().padLeft(2, '0')}:${utcMin.toString().padLeft(2, '0')}';
      } catch (_) {
        final now = DateTime.now();
        locStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
      }
    } else {
      final now = DateTime.now();
      locStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'LOC ',
                style: TextStyle(color: RP1Colors.labelText, fontSize: 9),
              ),
              Text(
                locStr,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'UTC ',
                style: TextStyle(color: RP1Colors.labelText, fontSize: 9),
              ),
              Text(
                utcStr,
                style: TextStyle(
                  color: RP1Colors.secondaryText,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGearButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onSettingsTap,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: Icon(
            Icons.settings,
            color: RP1Colors.gearIcon,
            size: 28,
          ),
        ),
      ),
    );
  }
}
