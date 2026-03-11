import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_settings.dart';

/// Persists and loads AppSettings from shared_preferences.
class SettingsService {
  static const _prefix = 'rp1_';

  Future<AppSettings> load() async {
    final prefs = await SharedPreferences.getInstance();

    return AppSettings(
      orientationLock: OrientationLock.values[prefs.getInt('${_prefix}orientationLock') ?? 0],
      speedUnit: SpeedUnit.values[prefs.getInt('${_prefix}speedUnit') ?? 0],
      altitudeUnit: AltitudeUnit.values[prefs.getInt('${_prefix}altitudeUnit') ?? 0],
      timeDisplay: TimeDisplay.values[prefs.getInt('${_prefix}timeDisplay') ?? 2],
      magneticMode: MagneticMode.values[prefs.getInt('${_prefix}magneticMode') ?? 0],
      qnh: prefs.getDouble('${_prefix}qnh') ?? 29.92,
      baroUnit: BaroUnit.values[prefs.getInt('${_prefix}baroUnit') ?? 0],
      timerMode: TimerMode.values[prefs.getInt('${_prefix}timerMode') ?? 1],
      autoStartThreshold: prefs.getDouble('${_prefix}autoStartThreshold') ?? 15.0,
      autoStopThreshold: prefs.getDouble('${_prefix}autoStopThreshold') ?? 5.0,
      autoStopDelay: prefs.getInt('${_prefix}autoStopDelay') ?? 30,
      loggingEnabled: prefs.getBool('${_prefix}loggingEnabled') ?? true,
      saveLocation: prefs.getString('${_prefix}saveLocation'),
      groundLevelPitchOffset: prefs.getDouble('${_prefix}groundPitchOffset') ?? 0.0,
      flightLevelPitchOffset: prefs.getDouble('${_prefix}flightPitchOffset') ?? 0.0,
      hasGroundCalibration: prefs.getBool('${_prefix}hasGroundCal') ?? false,
      hasFlightCalibration: prefs.getBool('${_prefix}hasFlightCal') ?? false,
      groundCalibrationDate: _getDateTime(prefs, '${_prefix}groundCalDate'),
      flightCalibrationDate: _getDateTime(prefs, '${_prefix}flightCalDate'),
      hardIronX: prefs.getDouble('${_prefix}hardIronX') ?? 0.0,
      hardIronY: prefs.getDouble('${_prefix}hardIronY') ?? 0.0,
      hardIronZ: prefs.getDouble('${_prefix}hardIronZ') ?? 0.0,
      hasCompassCalibration: prefs.getBool('${_prefix}hasCompassCal') ?? false,
      compassCalibrationDate: _getDateTime(prefs, '${_prefix}compassCalDate'),
      compassAccuracy: prefs.getDouble('${_prefix}compassAccuracy') ?? 0.0,
    );
  }

  Future<void> save(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('${_prefix}orientationLock', settings.orientationLock.index);
    await prefs.setInt('${_prefix}speedUnit', settings.speedUnit.index);
    await prefs.setInt('${_prefix}altitudeUnit', settings.altitudeUnit.index);
    await prefs.setInt('${_prefix}timeDisplay', settings.timeDisplay.index);
    await prefs.setInt('${_prefix}magneticMode', settings.magneticMode.index);
    await prefs.setDouble('${_prefix}qnh', settings.qnh);
    await prefs.setInt('${_prefix}baroUnit', settings.baroUnit.index);
    await prefs.setInt('${_prefix}timerMode', settings.timerMode.index);
    await prefs.setDouble('${_prefix}autoStartThreshold', settings.autoStartThreshold);
    await prefs.setDouble('${_prefix}autoStopThreshold', settings.autoStopThreshold);
    await prefs.setInt('${_prefix}autoStopDelay', settings.autoStopDelay);
    await prefs.setBool('${_prefix}loggingEnabled', settings.loggingEnabled);
    if (settings.saveLocation != null) {
      await prefs.setString('${_prefix}saveLocation', settings.saveLocation!);
    }
    await prefs.setDouble('${_prefix}groundPitchOffset', settings.groundLevelPitchOffset);
    await prefs.setDouble('${_prefix}flightPitchOffset', settings.flightLevelPitchOffset);
    await prefs.setBool('${_prefix}hasGroundCal', settings.hasGroundCalibration);
    await prefs.setBool('${_prefix}hasFlightCal', settings.hasFlightCalibration);
    _setDateTime(prefs, '${_prefix}groundCalDate', settings.groundCalibrationDate);
    _setDateTime(prefs, '${_prefix}flightCalDate', settings.flightCalibrationDate);
    await prefs.setDouble('${_prefix}hardIronX', settings.hardIronX);
    await prefs.setDouble('${_prefix}hardIronY', settings.hardIronY);
    await prefs.setDouble('${_prefix}hardIronZ', settings.hardIronZ);
    await prefs.setBool('${_prefix}hasCompassCal', settings.hasCompassCalibration);
    _setDateTime(prefs, '${_prefix}compassCalDate', settings.compassCalibrationDate);
    await prefs.setDouble('${_prefix}compassAccuracy', settings.compassAccuracy);
  }

  DateTime? _getDateTime(SharedPreferences prefs, String key) {
    final ms = prefs.getInt(key);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  Future<void> _setDateTime(SharedPreferences prefs, String key, DateTime? dt) async {
    if (dt != null) {
      await prefs.setInt(key, dt.millisecondsSinceEpoch);
    }
  }
}
