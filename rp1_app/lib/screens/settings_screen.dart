import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flight_data_provider.dart';
import '../models/app_settings.dart';
import '../utils/colors.dart';
import '../widgets/qnh_modal.dart';
import 'compass_calibration_screen.dart';
import 'level_calibration_screen.dart';

/// Screen 2: Settings Screen — full-screen overlay with all configuration options.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RP1Colors.screenBackground,
      appBar: AppBar(
        backgroundColor: RP1Colors.barBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'SETTINGS',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<FlightDataProvider>(
        builder: (context, provider, _) {
          final settings = provider.settings;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('DISPLAY'),
              _buildOrientationSelector(context, provider, settings),
              _buildSpeedUnitSelector(context, provider, settings),
              _buildAltUnitSelector(context, provider, settings),
              _buildTimeDisplaySelector(context, provider, settings),
              const SizedBox(height: 24),

              _buildSectionHeader('NAVIGATION'),
              _buildMagModeSelector(context, provider, settings),
              const SizedBox(height: 24),

              _buildSectionHeader('ALTIMETER'),
              _buildQnhButton(context, provider, settings),
              _buildBaroUnitSelector(context, provider, settings),
              const SizedBox(height: 24),

              _buildSectionHeader('FLIGHT TIMER'),
              _buildTimerModeSelector(context, provider, settings),
              _buildNumericSetting(
                'Auto start threshold',
                '${settings.autoStartThreshold.toStringAsFixed(0)} kts',
                () => _editNumeric(context, provider, 'autoStartThreshold',
                    settings.autoStartThreshold, 'knots'),
              ),
              _buildNumericSetting(
                'Auto stop threshold',
                '${settings.autoStopThreshold.toStringAsFixed(0)} kts',
                () => _editNumeric(context, provider, 'autoStopThreshold',
                    settings.autoStopThreshold, 'knots'),
              ),
              _buildNumericSetting(
                'Auto stop delay',
                '${settings.autoStopDelay} seconds',
                () => _editNumericInt(context, provider, 'autoStopDelay',
                    settings.autoStopDelay, 'seconds'),
              ),
              const SizedBox(height: 24),

              _buildSectionHeader('DATA LOGGING'),
              _buildToggle(
                'Logging enabled',
                settings.loggingEnabled,
                (val) => provider.updateSettings(settings.copyWith(loggingEnabled: val)),
              ),
              _buildActionButton('Export all logs', Icons.share, () {
                _exportLogs(context, provider);
              }),
              _buildActionButton('Delete all logs', Icons.delete, () {
                _confirmDeleteLogs(context, provider);
              }, color: RP1Colors.alertRed),
              const SizedBox(height: 24),

              _buildSectionHeader('CALIBRATION'),
              _buildCalibrationItem(
                'Set Ground Level',
                'Park aircraft on flat level ground in normal position. Do not prop the nose.',
                settings.hasGroundCalibration
                    ? 'Last calibrated: ${_formatDate(settings.groundCalibrationDate)}'
                    : 'Not calibrated',
                'Open Level Calibration',
                () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const LevelCalibrationScreen()),
                ),
              ),
              _buildCalibrationItem(
                'Set Flight Level',
                'Establish stable, straight-and-level cruise flight before proceeding.',
                settings.hasFlightCalibration
                    ? 'Last calibrated: ${_formatDate(settings.flightCalibrationDate)}'
                    : 'Not calibrated',
                'Open Level Calibration',
                () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const LevelCalibrationScreen()),
                ),
              ),
              _buildCalibrationItem(
                'Compass Calibration Wizard',
                'Compensates for magnetic interference from your aircraft.',
                settings.hasCompassCalibration
                    ? 'Last calibrated: ${_formatDate(settings.compassCalibrationDate)} · Accuracy: ±${settings.compassAccuracy.toStringAsFixed(1)}°'
                    : 'Never calibrated',
                'Start Wizard',
                () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CompassCalibrationScreen()),
                ),
              ),
              const SizedBox(height: 24),

              // Coming Soon items
              _buildSectionHeader('COMING SOON'),
              _buildComingSoon('AGL Altitude'),
              _buildComingSoon('Synthetic Vision'),
              _buildComingSoon('Moving Map'),
              _buildComingSoon('Flight Recording Playback'),
              const SizedBox(height: 24),

              _buildSectionHeader('ABOUT'),
              _buildInfoRow('App version', '1.0.0'),
              _buildInfoRow('Hardware firmware', provider.currentData.firmwareVer),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'Rhythm Aviation · RP-1',
                  style: TextStyle(
                    color: RP1Colors.secondaryText,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RP1Colors.barBackground,
                  border: Border.all(color: RP1Colors.borderMedium),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'FOR SITUATIONAL AWARENESS ONLY. NOT CERTIFIED. NOT FOR PRIMARY NAVIGATION OR ATTITUDE REFERENCE. NOT FAA OR TRANSPORT CANADA APPROVED. USE AT YOUR OWN RISK.',
                  style: TextStyle(
                    color: RP1Colors.labelText,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          color: RP1Colors.activeGreen,
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildOrientationSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Orientation lock',
      ['Landscape', 'Portrait', 'Auto'],
      s.orientationLock.index,
      (i) => p.updateSettings(s.copyWith(orientationLock: OrientationLock.values[i])),
    );
  }

  Widget _buildSpeedUnitSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Units — Airspeed',
      ['Knots', 'MPH', 'KM/H'],
      s.speedUnit.index,
      (i) => p.updateSettings(s.copyWith(speedUnit: SpeedUnit.values[i])),
    );
  }

  Widget _buildAltUnitSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Units — Altitude',
      ['Feet', 'Metres'],
      s.altitudeUnit.index,
      (i) => p.updateSettings(s.copyWith(altitudeUnit: AltitudeUnit.values[i])),
    );
  }

  Widget _buildTimeDisplaySelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Time display',
      ['Local', 'UTC', 'Both'],
      s.timeDisplay.index,
      (i) => p.updateSettings(s.copyWith(timeDisplay: TimeDisplay.values[i])),
    );
  }

  Widget _buildMagModeSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSelector(
          'Magnetic mode',
          ['Compass', 'Gyro Only'],
          s.magneticMode.index,
          (i) => p.updateSettings(s.copyWith(magneticMode: MagneticMode.values[i])),
        ),
        if (s.magneticMode == MagneticMode.gyroOnly)
          Container(
            margin: const EdgeInsets.only(left: 16, bottom: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: RP1Colors.warningYellow.withOpacity(0.1),
              border: Border.all(color: RP1Colors.warningYellow.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'Heading will drift. Reset to runway heading before flight.',
              style: TextStyle(color: RP1Colors.warningYellow, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildBaroUnitSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Baro units',
      ['Inches Hg', 'hPa', 'mbar'],
      s.baroUnit.index,
      (i) => p.updateSettings(s.copyWith(baroUnit: BaroUnit.values[i])),
    );
  }

  Widget _buildTimerModeSelector(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildSelector(
      'Timer mode',
      ['Manual', 'Auto'],
      s.timerMode.index,
      (i) => p.updateSettings(s.copyWith(timerMode: TimerMode.values[i])),
    );
  }

  Widget _buildQnhButton(
      BuildContext ctx, FlightDataProvider p, AppSettings s) {
    return _buildActionButton(
      'QNH: ${s.qnhDisplay} ${s.baroUnitLabel}',
      Icons.speed,
      () {
        showDialog(
          context: ctx,
          barrierColor: Colors.transparent,
          builder: (_) => QnhModal(
            currentQnh: s.qnh,
            isInHg: s.baroUnit == BaroUnit.inHg,
            onConfirm: (qnh) => p.updateQnh(qnh),
          ),
        );
      },
    );
  }

  Widget _buildSelector(
      String label, List<String> options, int selected, Function(int) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          ...List.generate(options.length, (i) {
            final isSelected = i == selected;
            return Padding(
              padding: const EdgeInsets.only(left: 4),
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? RP1Colors.activeGreen.withOpacity(0.2) : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? RP1Colors.activeGreen : RP1Colors.borderMedium,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    options[i],
                    style: TextStyle(
                      color: isSelected ? RP1Colors.activeGreen : RP1Colors.secondaryText,
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildToggle(String label, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: RP1Colors.activeGreen,
          ),
        ],
      ),
    );
  }

  Widget _buildNumericSetting(String label, String value, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: RP1Colors.barBackground,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: RP1Colors.borderLight),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
                ),
                Text(value, style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14)),
                const SizedBox(width: 8),
                Icon(Icons.edit, color: RP1Colors.labelText, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap,
      {Color? color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: RP1Colors.barBackground,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: RP1Colors.borderLight),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(icon, color: color ?? RP1Colors.secondaryText, size: 18),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(color: color ?? Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalibrationItem(String title, String description,
      String status, String buttonLabel, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(description,
              style: TextStyle(color: RP1Colors.secondaryText, fontSize: 12)),
          const SizedBox(height: 6),
          Text(status,
              style: TextStyle(color: RP1Colors.labelText, fontSize: 11)),
          const SizedBox(height: 8),
          Material(
            color: RP1Colors.activeGreen.withOpacity(0.15),
            borderRadius: BorderRadius.circular(4),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(4),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: RP1Colors.activeGreen),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  buttonLabel,
                  style: TextStyle(
                    color: RP1Colors.activeGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoon(String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: RP1Colors.inactiveText, fontSize: 14),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(color: RP1Colors.inactiveText),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              'Coming Soon',
              style: TextStyle(color: RP1Colors.inactiveText, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Unknown';
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  void _editNumeric(BuildContext context, FlightDataProvider provider,
      String field, double currentValue, String unit) {
    final controller = TextEditingController(text: currentValue.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: RP1Colors.barBackground,
        title: Text('Edit value', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white, fontSize: 20),
          decoration: InputDecoration(
            suffixText: unit,
            suffixStyle: TextStyle(color: RP1Colors.secondaryText),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: RP1Colors.borderMedium),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: RP1Colors.alertRed)),
          ),
          TextButton(
            onPressed: () {
              final val = double.tryParse(controller.text);
              if (val != null) {
                final s = provider.settings;
                switch (field) {
                  case 'autoStartThreshold':
                    provider.updateSettings(s.copyWith(autoStartThreshold: val));
                    break;
                  case 'autoStopThreshold':
                    provider.updateSettings(s.copyWith(autoStopThreshold: val));
                    break;
                }
              }
              Navigator.pop(ctx);
            },
            child: Text('Save', style: TextStyle(color: RP1Colors.activeGreen)),
          ),
        ],
      ),
    );
  }

  void _editNumericInt(BuildContext context, FlightDataProvider provider,
      String field, int currentValue, String unit) {
    final controller = TextEditingController(text: currentValue.toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: RP1Colors.barBackground,
        title: Text('Edit value', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white, fontSize: 20),
          decoration: InputDecoration(
            suffixText: unit,
            suffixStyle: TextStyle(color: RP1Colors.secondaryText),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: RP1Colors.borderMedium),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: RP1Colors.alertRed)),
          ),
          TextButton(
            onPressed: () {
              final val = int.tryParse(controller.text);
              if (val != null) {
                final s = provider.settings;
                switch (field) {
                  case 'autoStopDelay':
                    provider.updateSettings(s.copyWith(autoStopDelay: val));
                    break;
                }
              }
              Navigator.pop(ctx);
            },
            child: Text('Save', style: TextStyle(color: RP1Colors.activeGreen)),
          ),
        ],
      ),
    );
  }

  void _exportLogs(BuildContext context, FlightDataProvider provider) async {
    final logs = await provider.loggingService.getAllLogs();
    if (logs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No log files to export')),
      );
      return;
    }
    // In production, use share_plus to share files
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${logs.length} log files ready to share')),
    );
  }

  void _confirmDeleteLogs(BuildContext context, FlightDataProvider provider) async {
    final logs = await provider.loggingService.getAllLogs();
    if (logs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No log files to delete')),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: RP1Colors.barBackground,
        title: const Text('Delete all logs?', style: TextStyle(color: Colors.white)),
        content: Text(
          'Delete ${logs.length} log files? This cannot be undone.',
          style: TextStyle(color: RP1Colors.secondaryText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: RP1Colors.secondaryText)),
          ),
          TextButton(
            onPressed: () {
              provider.loggingService.deleteAllLogs();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All logs deleted')),
              );
            },
            child: Text('Delete', style: TextStyle(color: RP1Colors.alertRed)),
          ),
        ],
      ),
    );
  }
}
