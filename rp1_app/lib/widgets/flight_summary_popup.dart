import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../services/logging_service.dart';

/// Flight summary popup shown when flight timer stops.
class FlightSummaryPopup extends StatelessWidget {
  final FlightStats stats;
  final VoidCallback onShareLog;
  final VoidCallback onDismiss;

  const FlightSummaryPopup({
    super.key,
    required this.stats,
    required this.onShareLog,
    required this.onDismiss,
  });

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final s = d.inSeconds % 60;
    return '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(40),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: RP1Colors.barBackground,
          border: Border.all(color: RP1Colors.borderMedium, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'FLIGHT COMPLETE',
              style: TextStyle(
                color: RP1Colors.activeGreen,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Container(height: 1, color: RP1Colors.borderMedium),
            const SizedBox(height: 12),
            _buildStatRow('Duration', _formatDuration(stats.duration)),
            _buildStatRow('Distance', '${stats.distanceNm.toStringAsFixed(1)} nm'),
            _buildStatRow('Max Altitude', '${stats.maxAltitude} ft'),
            _buildStatRow('Max Speed', '${stats.maxSpeed.toStringAsFixed(0)} kts'),
            _buildStatRow('Max G-Load', '${stats.maxGLoad.toStringAsFixed(1)} G'),
            _buildStatRow('Log saved', stats.logFileName),
            const SizedBox(height: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildButton('SHARE LOG', RP1Colors.activeGreen, onShareLog),
                const SizedBox(width: 12),
                _buildButton('DISMISS', RP1Colors.secondaryText, onDismiss),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String label, Color color, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 1.5),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
