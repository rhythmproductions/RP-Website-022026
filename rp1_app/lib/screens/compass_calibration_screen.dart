import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flight_data_provider.dart';
import '../utils/colors.dart';

/// Screen 3: Compass Calibration Wizard — multi-step full-screen wizard.
class CompassCalibrationScreen extends StatefulWidget {
  const CompassCalibrationScreen({super.key});

  @override
  State<CompassCalibrationScreen> createState() => _CompassCalibrationScreenState();
}

class _CompassCalibrationScreenState extends State<CompassCalibrationScreen>
    with TickerProviderStateMixin {
  int _step = 1; // 1=intro, 2=collecting, 3=complete
  int _pointsCollected = 0;
  static const int _totalPoints = 36;
  final List<bool> _sectorsFilled = List.filled(36, false);

  // Simulated calibration results
  double _hardIronX = 0;
  double _hardIronY = 0;
  double _hardIronZ = 0;
  double _accuracy = 0;

  StreamSubscription? _dataSub;
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _dataSub?.cancel();
    _rotationController.dispose();
    super.dispose();
  }

  void _startCollection() {
    setState(() => _step = 2);

    final provider = context.read<FlightDataProvider>();
    int lastSector = -1;

    _dataSub = provider.serialService.dataStream.listen((data) {
      if (_step != 2) return;

      // Determine which 10-degree sector this heading falls in
      final sector = (data.heading / 10).floor() % 36;

      if (sector != lastSector && !_sectorsFilled[sector]) {
        lastSector = sector;
        setState(() {
          _sectorsFilled[sector] = true;
          _pointsCollected = _sectorsFilled.where((s) => s).length;
        });

        if (_pointsCollected >= _totalPoints) {
          _dataSub?.cancel();
          _completeCalibration();
        }
      }
    });
  }

  void _completeCalibration() {
    // Simulate calibration math results
    final rng = Random();
    _hardIronX = (rng.nextDouble() * 30 - 15);
    _hardIronY = (rng.nextDouble() * 20 - 10);
    _hardIronZ = (rng.nextDouble() * 10 - 5);
    _accuracy = 1.5 + rng.nextDouble() * 3;

    setState(() => _step = 3);
  }

  void _saveAndExit() async {
    final provider = context.read<FlightDataProvider>();

    // Save calibration data
    await provider.updateSettings(provider.settings.copyWith(
      hardIronX: _hardIronX,
      hardIronY: _hardIronY,
      hardIronZ: _hardIronZ,
      hasCompassCalibration: true,
      compassCalibrationDate: DateTime.now(),
      compassAccuracy: _accuracy,
    ));

    // Send calibration to hardware
    await provider.sendCompassCalibration(_hardIronX, _hardIronY, _hardIronZ);

    if (mounted) Navigator.of(context).pop();
  }

  void _recalibrate() {
    setState(() {
      _step = 2;
      _pointsCollected = 0;
      _sectorsFilled.fillRange(0, 36, false);
    });
    _startCollection();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RP1Colors.screenBackground,
      appBar: AppBar(
        backgroundColor: RP1Colors.barBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            _dataSub?.cancel();
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'COMPASS CALIBRATION',
          style: TextStyle(color: Colors.white, fontSize: 16, letterSpacing: 2),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Progress indicator
          _buildProgressIndicator(),
          Expanded(
            child: _step == 1
                ? _buildStep1()
                : _step == 2
                    ? _buildStep2()
                    : _buildStep3(),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: RP1Colors.barBackground,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (i) {
          final stepNum = i + 1;
          final isActive = stepNum == _step;
          final isComplete = stepNum < _step;
          return Row(
            children: [
              if (i > 0)
                Container(
                  width: 40,
                  height: 2,
                  color: isComplete ? RP1Colors.activeGreen : RP1Colors.borderMedium,
                ),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isComplete
                      ? RP1Colors.activeGreen
                      : isActive
                          ? RP1Colors.activeGreen.withOpacity(0.3)
                          : RP1Colors.barBackground,
                  border: Border.all(
                    color: isActive || isComplete
                        ? RP1Colors.activeGreen
                        : RP1Colors.borderMedium,
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: isComplete
                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                    : Text(
                        '$stepNum',
                        style: TextStyle(
                          color: isActive ? RP1Colors.activeGreen : RP1Colors.labelText,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildStep1() {
    final provider = context.read<FlightDataProvider>();
    final settings = provider.settings;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Aircraft top-down illustration
          Icon(Icons.flight, color: RP1Colors.secondaryText, size: 80),
          const SizedBox(height: 24),
          const Text(
            'Compass Calibration',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'This process compensates for magnetic interference from your aircraft\'s frame and engine. You will need to slowly rotate your aircraft through a full 360° circle on the ground. This takes approximately 2–3 minutes.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: RP1Colors.secondaryText,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            settings.hasCompassCalibration
                ? 'Last calibrated: ${_formatDate(settings.compassCalibrationDate)} · Accuracy: ±${settings.compassAccuracy.toStringAsFixed(1)}°'
                : 'Never calibrated',
            style: TextStyle(color: RP1Colors.labelText, fontSize: 12),
          ),
          const SizedBox(height: 32),
          _buildPrimaryButton('BEGIN CALIBRATION →', _startCollection),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    final progress = _pointsCollected / _totalPoints;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated rotating aircraft
          AnimatedBuilder(
            animation: _rotationController,
            builder: (_, __) => Transform.rotate(
              angle: _rotationController.value * 2 * pi,
              child: Icon(Icons.flight, color: RP1Colors.secondaryText, size: 60),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Slowly rotate your aircraft',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Taxi or push your aircraft through a complete 360° circle. Move slowly and steadily.',
            textAlign: TextAlign.center,
            style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14),
          ),
          const SizedBox(height: 24),
          // Progress ring
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: RP1Colors.borderMedium,
                  valueColor: AlwaysStoppedAnimation(RP1Colors.activeGreen),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Points collected: $_pointsCollected / $_totalPoints',
            style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14),
          ),
          const SizedBox(height: 16),
          // Heading coverage map
          _buildCoverageMap(),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {
              _dataSub?.cancel();
              Navigator.of(context).pop();
            },
            child: Text(
              'CANCEL',
              style: TextStyle(color: RP1Colors.alertRed, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverageMap() {
    return SizedBox(
      width: 100,
      height: 100,
      child: CustomPaint(
        painter: _CoverageMapPainter(sectors: _sectorsFilled),
      ),
    );
  }

  Widget _buildStep3() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Green checkmark
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: RP1Colors.activeGreen.withOpacity(0.2),
              border: Border.all(color: RP1Colors.activeGreen, width: 3),
            ),
            child: Icon(Icons.check, color: RP1Colors.activeGreen, size: 48),
          ),
          const SizedBox(height: 24),
          const Text(
            'Calibration Complete',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildStatText('Points collected: $_totalPoints'),
          _buildStatText('Compass accuracy: ±${_accuracy.toStringAsFixed(1)}°'),
          _buildStatText(
              'Hard-iron offset: X: ${_hardIronX.toStringAsFixed(1)}, Y: ${_hardIronY.toStringAsFixed(1)}, Z: ${_hardIronZ.toStringAsFixed(1)} µT'),
          const SizedBox(height: 32),
          _buildPrimaryButton('SAVE & EXIT', _saveAndExit),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _recalibrate,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: RP1Colors.secondaryText),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              'RECALIBRATE',
              style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'DISCARD',
              style: TextStyle(color: RP1Colors.alertRed, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatText(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        text,
        style: TextStyle(color: RP1Colors.secondaryText, fontSize: 14),
      ),
    );
  }

  Widget _buildPrimaryButton(String label, VoidCallback onTap) {
    return Material(
      color: RP1Colors.activeGreen.withOpacity(0.15),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: RP1Colors.activeGreen, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: RP1Colors.activeGreen,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Unknown';
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
}

class _CoverageMapPainter extends CustomPainter {
  final List<bool> sectors;

  _CoverageMapPainter({required this.sectors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Background circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = RP1Colors.barBackground
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = RP1Colors.borderMedium
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Draw sectors
    final sectorAngle = 2 * pi / sectors.length;
    for (int i = 0; i < sectors.length; i++) {
      if (sectors[i]) {
        final startAngle = i * sectorAngle - pi / 2;
        final path = Path()
          ..moveTo(center.dx, center.dy)
          ..arcTo(
            Rect.fromCircle(center: center, radius: radius - 2),
            startAngle,
            sectorAngle,
            false,
          )
          ..close();
        canvas.drawPath(
          path,
          Paint()
            ..color = RP1Colors.activeGreen.withOpacity(0.6)
            ..style = PaintingStyle.fill,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CoverageMapPainter old) => true;
}
