/// All user-configurable settings for the RP-1 app.
enum SpeedUnit { knots, mph, kmh }
enum AltitudeUnit { feet, metres }
enum TimeDisplay { local, utc, both }
enum OrientationLock { landscape, portrait, auto }
enum MagneticMode { compass, gyroOnly }
enum TimerMode { manual, auto }
enum BaroUnit { inHg, hPa, mbar }

class AppSettings {
  // Display
  final OrientationLock orientationLock;
  final SpeedUnit speedUnit;
  final AltitudeUnit altitudeUnit;
  final TimeDisplay timeDisplay;

  // Navigation
  final MagneticMode magneticMode;

  // Altimeter
  final double qnh; // in inches Hg
  final BaroUnit baroUnit;

  // Flight Timer
  final TimerMode timerMode;
  final double autoStartThreshold; // knots
  final double autoStopThreshold; // knots
  final int autoStopDelay; // seconds

  // Data Logging
  final bool loggingEnabled;
  final String? saveLocation;

  // Calibration
  final double groundLevelPitchOffset;
  final double flightLevelPitchOffset;
  final bool hasGroundCalibration;
  final bool hasFlightCalibration;
  final DateTime? groundCalibrationDate;
  final DateTime? flightCalibrationDate;

  // Compass calibration
  final double hardIronX;
  final double hardIronY;
  final double hardIronZ;
  final bool hasCompassCalibration;
  final DateTime? compassCalibrationDate;
  final double compassAccuracy;

  const AppSettings({
    this.orientationLock = OrientationLock.landscape,
    this.speedUnit = SpeedUnit.knots,
    this.altitudeUnit = AltitudeUnit.feet,
    this.timeDisplay = TimeDisplay.both,
    this.magneticMode = MagneticMode.compass,
    this.qnh = 29.92,
    this.baroUnit = BaroUnit.inHg,
    this.timerMode = TimerMode.auto,
    this.autoStartThreshold = 15.0,
    this.autoStopThreshold = 5.0,
    this.autoStopDelay = 30,
    this.loggingEnabled = true,
    this.saveLocation,
    this.groundLevelPitchOffset = 0.0,
    this.flightLevelPitchOffset = 0.0,
    this.hasGroundCalibration = false,
    this.hasFlightCalibration = false,
    this.groundCalibrationDate,
    this.flightCalibrationDate,
    this.hardIronX = 0.0,
    this.hardIronY = 0.0,
    this.hardIronZ = 0.0,
    this.hasCompassCalibration = false,
    this.compassCalibrationDate,
    this.compassAccuracy = 0.0,
  });

  AppSettings copyWith({
    OrientationLock? orientationLock,
    SpeedUnit? speedUnit,
    AltitudeUnit? altitudeUnit,
    TimeDisplay? timeDisplay,
    MagneticMode? magneticMode,
    double? qnh,
    BaroUnit? baroUnit,
    TimerMode? timerMode,
    double? autoStartThreshold,
    double? autoStopThreshold,
    int? autoStopDelay,
    bool? loggingEnabled,
    String? saveLocation,
    double? groundLevelPitchOffset,
    double? flightLevelPitchOffset,
    bool? hasGroundCalibration,
    bool? hasFlightCalibration,
    DateTime? groundCalibrationDate,
    DateTime? flightCalibrationDate,
    double? hardIronX,
    double? hardIronY,
    double? hardIronZ,
    bool? hasCompassCalibration,
    DateTime? compassCalibrationDate,
    double? compassAccuracy,
  }) {
    return AppSettings(
      orientationLock: orientationLock ?? this.orientationLock,
      speedUnit: speedUnit ?? this.speedUnit,
      altitudeUnit: altitudeUnit ?? this.altitudeUnit,
      timeDisplay: timeDisplay ?? this.timeDisplay,
      magneticMode: magneticMode ?? this.magneticMode,
      qnh: qnh ?? this.qnh,
      baroUnit: baroUnit ?? this.baroUnit,
      timerMode: timerMode ?? this.timerMode,
      autoStartThreshold: autoStartThreshold ?? this.autoStartThreshold,
      autoStopThreshold: autoStopThreshold ?? this.autoStopThreshold,
      autoStopDelay: autoStopDelay ?? this.autoStopDelay,
      loggingEnabled: loggingEnabled ?? this.loggingEnabled,
      saveLocation: saveLocation ?? this.saveLocation,
      groundLevelPitchOffset: groundLevelPitchOffset ?? this.groundLevelPitchOffset,
      flightLevelPitchOffset: flightLevelPitchOffset ?? this.flightLevelPitchOffset,
      hasGroundCalibration: hasGroundCalibration ?? this.hasGroundCalibration,
      hasFlightCalibration: hasFlightCalibration ?? this.hasFlightCalibration,
      groundCalibrationDate: groundCalibrationDate ?? this.groundCalibrationDate,
      flightCalibrationDate: flightCalibrationDate ?? this.flightCalibrationDate,
      hardIronX: hardIronX ?? this.hardIronX,
      hardIronY: hardIronY ?? this.hardIronY,
      hardIronZ: hardIronZ ?? this.hardIronZ,
      hasCompassCalibration: hasCompassCalibration ?? this.hasCompassCalibration,
      compassCalibrationDate: compassCalibrationDate ?? this.compassCalibrationDate,
      compassAccuracy: compassAccuracy ?? this.compassAccuracy,
    );
  }

  /// Get the effective pitch offset (flight level overrides ground level).
  double get effectivePitchOffset =>
      hasFlightCalibration ? flightLevelPitchOffset : groundLevelPitchOffset;

  /// Convert QNH to hPa.
  double get qnhHpa => qnh * 33.8639;

  /// Display QNH in the selected unit.
  String get qnhDisplay {
    switch (baroUnit) {
      case BaroUnit.inHg:
        return qnh.toStringAsFixed(2);
      case BaroUnit.hPa:
        return qnhHpa.toStringAsFixed(0);
      case BaroUnit.mbar:
        return qnhHpa.toStringAsFixed(0);
    }
  }

  String get baroUnitLabel {
    switch (baroUnit) {
      case BaroUnit.inHg:
        return 'IN';
      case BaroUnit.hPa:
        return 'HPA';
      case BaroUnit.mbar:
        return 'MB';
    }
  }
}
