import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flight_data_provider.dart';
import '../utils/colors.dart';

/// Screen 4: Level Calibration — two-section screen for ground and flight level.
class LevelCalibrationScreen extends StatefulWidget {
  const LevelCalibrationScreen({super.key});

  @override
  State<LevelCalibrationScreen> createState() => _LevelCalibrationScreenState();
}

class _LevelCalibrationScreenState extends State<LevelCalibrationScreen> {
  bool _groundCapturing = false;
  bool _flightCapturing = false;
  int _groundCountdown = 0;
  int _flightCountdown = 0;
  double _flightProgress = 0;

  Timer? _groundTimer;
  Timer? _flightTimer;

  // Accumulated pitch samples for averaging
  final List<double> _pitchSamples = [];
  StreamSubscription? _dataSub;

  @override
  void dispose() {
    _groundTimer?.cancel();
    _flightTimer?.cancel();
    _dataSub?.cancel();
    super.dispose();
  }

  void _captureGroundLevel() {
    setState(() {
      _groundCapturing = true;
      _groundCountdown = 3;
    });

    _pitchSamples.clear();
    final provider = context.read<FlightDataProvider>();

    // Collect samples during countdown
    _dataSub = provider.serialService.dataStream.listen((data) {
      _pitchSamples.add(data.pitch);
    });

    _groundTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _groundCountdown--);
      if (_groundCountdown <= 0) {
        timer.cancel();
        _dataSub?.cancel();

        // Calculate average pitch
        final avgPitch = _pitchSamples.isEmpty
            ? 0.0
            : _pitchSamples.reduce((a, b) => a + b) / _pitchSamples.length;

        provider.updateSettings(provider.settings.copyWith(
          groundLevelPitchOffset: avgPitch,
          hasGroundCalibration: true,
          groundCalibrationDate: DateTime.now(),
        ));

        setState(() => _groundCapturing = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ground level captured: ${avgPitch.toStringAsFixed(2)}° offset'),
            backgroundColor: RP1Colors.activeGreen,
          ),
        );
      }
    });
  }

  void _captureFlightLevel() {
    setState(() {
      _flightCapturing = true;
      _flightCountdown = 10;
      _flightProgress = 0;
    });

    _pitchSamples.clear();
    final provider = context.read<FlightDataProvider>();

    // Collect samples during 10-second capture
    _dataSub = provider.serialService.dataStream.listen((data) {
      _pitchSamples.add(data.pitch);
    });

    _flightTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _flightCountdown--;
        _flightProgress = (10 - _flightCountdown) / 10.0;
      });

      if (_flightCountdown <= 0) {
        timer.cancel();
        _dataSub?.cancel();

        // Calculate average pitch
        final avgPitch = _pitchSamples.isEmpty
            ? 0.0
            : _pitchSamples.reduce((a, b) => a + b) / _pitchSamples.length;

        provider.updateSettings(provider.settings.copyWith(
          flightLevelPitchOffset: avgPitch,
          hasFlightCalibration: true,
          flightCalibrationDate: DateTime.now(),
        ));

        setState(() => _flightCapturing = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Flight level captured: ${avgPitch.toStringAsFixed(2)}° offset'),
            backgroundColor: RP1Colors.activeGreen,
          ),
        );
      }
    });
  }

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
          'LEVEL CALIBRATION',
          style: TextStyle(color: Colors.white, fontSize: 16, letterSpacing: 2),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<FlightDataProvider>(
        builder: (context, provider, _) {
          final settings = provider.settings;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // Ground Level Section
              _buildSection(
                icon: Icons.flight_land,
                title: 'Ground Level Reference',
                description:
                    'Park on flat, level ground. Aircraft in normal parked position.',
                status: settings.hasGroundCalibration
                    ? 'Last calibrated: ${_formatDate(settings.groundCalibrationDate)}'
                    : 'Not calibrated',
                buttonLabel: _groundCapturing
                    ? 'CAPTURING... $_groundCountdown'
                    : 'CAPTURE GROUND LEVEL',
                onPressed: _groundCapturing ? null : _captureGroundLevel,
                isCapturing: _groundCapturing,
                progress: _groundCapturing ? (3 - _groundCountdown) / 3.0 : null,
              ),
              const SizedBox(height: 32),

              // Flight Level Section
              _buildSection(
                icon: Icons.flight,
                title: 'In-Flight Level Reference',
                description:
                    'Establish straight-and-level trimmed flight. Press the button and hold aircraft level for 10 seconds. This overrides the ground reference for pitch display.',
                status: settings.hasFlightCalibration
                    ? 'Last calibrated: ${_formatDate(settings.flightCalibrationDate)}'
                    : 'Not calibrated',
                buttonLabel: _flightCapturing
                    ? 'CAPTURING... $_flightCountdown'
                    : 'START 10-SECOND CAPTURE',
                onPressed: _flightCapturing ? null : _captureFlightLevel,
                isCapturing: _flightCapturing,
                progress: _flightCapturing ? _flightProgress : null,
                warning: 'ONLY USE IN STABLE CRUISE FLIGHT',
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required String description,
    required String status,
    required String buttonLabel,
    required VoidCallback? onPressed,
    required bool isCapturing,
    double? progress,
    String? warning,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: RP1Colors.barBackground,
        border: Border.all(color: RP1Colors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: RP1Colors.secondaryText, size: 32),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (warning != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: RP1Colors.warningYellow.withOpacity(0.1),
                border: Border.all(color: RP1Colors.warningYellow.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, color: RP1Colors.warningYellow, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    warning,
                    style: TextStyle(
                      color: RP1Colors.warningYellow,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: RP1Colors.secondaryText,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            status,
            style: TextStyle(color: RP1Colors.labelText, fontSize: 12),
          ),
          if (progress != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: RP1Colors.borderMedium,
                valueColor: AlwaysStoppedAnimation(RP1Colors.activeGreen),
                minHeight: 8,
              ),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: Material(
              color: onPressed != null
                  ? RP1Colors.activeGreen.withOpacity(0.15)
                  : RP1Colors.borderMedium.withOpacity(0.3),
              borderRadius: BorderRadius.circular(6),
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: onPressed != null
                          ? RP1Colors.activeGreen
                          : RP1Colors.labelText,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    buttonLabel,
                    style: TextStyle(
                      color: onPressed != null
                          ? RP1Colors.activeGreen
                          : RP1Colors.labelText,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Unknown';
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
}
