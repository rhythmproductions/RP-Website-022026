import 'dart:io';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import '../models/flight_data.dart';

/// Flight statistics calculated at log close.
class FlightStats {
  final Duration duration;
  final double distanceNm;
  final int maxAltitude;
  final double maxSpeed;
  final double maxGLoad;
  final String logFileName;

  const FlightStats({
    required this.duration,
    required this.distanceNm,
    required this.maxAltitude,
    required this.maxSpeed,
    required this.maxGLoad,
    required this.logFileName,
  });
}

/// Handles CSV data logging for flight recording.
class LoggingService {
  File? _logFile;
  IOSink? _sink;
  String _currentFileName = '';
  DateTime? _startTime;
  int _rowCount = 0;

  // Stats tracking
  int _maxAlt = 0;
  double _maxSpeed = 0;
  double _maxGLoad = 0;
  double _lastLat = 0;
  double _lastLon = 0;
  double _totalDistanceNm = 0;
  bool _hasLastPosition = false;

  bool get isLogging => _sink != null;
  String get currentFileName => _currentFileName;

  Future<String> get _logDirectory async {
    final dir = await getApplicationDocumentsDirectory();
    final logDir = Directory('${dir.path}/flight_logs');
    if (!await logDir.exists()) {
      await logDir.create(recursive: true);
    }
    return logDir.path;
  }

  /// Start a new flight log.
  Future<void> startLog() async {
    if (isLogging) return;

    _startTime = DateTime.now();
    final ts = _startTime!;
    _currentFileName =
        'RP1_${ts.year}${_pad(ts.month)}${_pad(ts.day)}_${_pad(ts.hour)}${_pad(ts.minute)}${_pad(ts.second)}.csv';

    final dir = await _logDirectory;
    _logFile = File('$dir/$_currentFileName');
    _sink = _logFile!.openWrite();

    // Write CSV header
    _sink!.writeln(
        'timestamp_utc,lat,lon,alt_baro_ft,groundspeed_kts,heading_deg,roll_deg,pitch_deg,vsi_fpm,g_load,gps_sats,battery_pct');

    _rowCount = 0;
    _maxAlt = 0;
    _maxSpeed = 0;
    _maxGLoad = 0;
    _totalDistanceNm = 0;
    _hasLastPosition = false;
  }

  /// Append a data row (called at 1Hz, downsampled from 10Hz).
  void logData(FlightData data) {
    if (!isLogging) return;

    final utc = data.utcTime ?? DateTime.now().toUtc().toString().substring(11, 19);

    _sink!.writeln(
        '$utc,${data.lat.toStringAsFixed(6)},${data.lon.toStringAsFixed(6)},${data.altBaro},${data.groundspeed.toStringAsFixed(1)},${data.heading},${data.roll.toStringAsFixed(1)},${data.pitch.toStringAsFixed(1)},${data.vsi},${data.gLoad.toStringAsFixed(2)},${data.gpsSats},${data.batteryPct}');

    _rowCount++;

    // Track stats
    if (data.altBaro > _maxAlt) _maxAlt = data.altBaro;
    if (data.groundspeed > _maxSpeed) _maxSpeed = data.groundspeed;
    if (data.gLoad > _maxGLoad) _maxGLoad = data.gLoad;

    // Calculate distance
    if (_hasLastPosition && data.gpsFix >= 2) {
      _totalDistanceNm += _haversineNm(_lastLat, _lastLon, data.lat, data.lon);
    }
    if (data.gpsFix >= 2) {
      _lastLat = data.lat;
      _lastLon = data.lon;
      _hasLastPosition = true;
    }
  }

  /// Stop logging and return flight statistics.
  Future<FlightStats?> stopLog() async {
    if (!isLogging) return null;

    await _sink!.flush();
    await _sink!.close();
    _sink = null;

    final duration = DateTime.now().difference(_startTime!);

    final stats = FlightStats(
      duration: duration,
      distanceNm: _totalDistanceNm,
      maxAltitude: _maxAlt,
      maxSpeed: _maxSpeed,
      maxGLoad: _maxGLoad,
      logFileName: _currentFileName,
    );

    _logFile = null;
    _currentFileName = '';
    _startTime = null;

    return stats;
  }

  /// Get all log files.
  Future<List<File>> getAllLogs() async {
    final dir = await _logDirectory;
    final logDir = Directory(dir);
    if (!await logDir.exists()) return [];
    return logDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.csv'))
        .toList()
      ..sort((a, b) => b.path.compareTo(a.path));
  }

  /// Get total storage used by logs.
  Future<int> getStorageUsed() async {
    final logs = await getAllLogs();
    int total = 0;
    for (final f in logs) {
      total += await f.length();
    }
    return total;
  }

  /// Delete all log files.
  Future<void> deleteAllLogs() async {
    final logs = await getAllLogs();
    for (final f in logs) {
      await f.delete();
    }
  }

  /// Get the path of the current or last log file.
  Future<String?> getLogFilePath() async {
    if (_logFile != null) return _logFile!.path;
    final logs = await getAllLogs();
    return logs.isNotEmpty ? logs.first.path : null;
  }

  /// Haversine distance in nautical miles.
  double _haversineNm(double lat1, double lon1, double lat2, double lon2) {
    const earthRadiusNm = 3440.065;
    final dLat = _toRad(lat2 - lat1);
    final dLon = _toRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRad(lat1)) * cos(_toRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusNm * c;
  }

  double _toRad(double deg) => deg * pi / 180;

  String _pad(int n) => n.toString().padLeft(2, '0');

  void dispose() {
    _sink?.close();
  }
}
