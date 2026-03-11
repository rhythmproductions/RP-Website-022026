import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/flight_data.dart';
import '../models/app_settings.dart';
import '../services/serial_service.dart';
import '../services/logging_service.dart';
import '../services/settings_service.dart';

/// Central state management for the RP-1 app.
class FlightDataProvider extends ChangeNotifier {
  final SerialService _serialService = SerialService();
  final LoggingService _loggingService = LoggingService();
  final SettingsService _settingsService = SettingsService();

  FlightData _currentData = const FlightData();
  FlightData _displayData = const FlightData(); // with pitch offset applied
  AppSettings _settings = const AppSettings();
  DeviceConnectionState _connectionState = DeviceConnectionState.disconnected;

  // VSI smoothing (3-sample rolling average)
  final List<int> _vsiBuffer = [];
  int _smoothedVsi = 0;

  // Timer state
  TimerState _timerState = TimerState.stopped;
  Duration _timerDuration = Duration.zero;
  Timer? _timerTick;
  DateTime? _timerStartTime;

  // Auto-stop tracking
  int _belowThresholdSeconds = 0;

  // Logging
  int _logTickCounter = 0;
  Timer? _logTimer;

  // Flight stats from last completed flight
  FlightStats? _lastFlightStats;

  StreamSubscription? _dataSub;
  StreamSubscription? _connSub;

  // Getters
  FlightData get currentData => _currentData;
  FlightData get displayData => _displayData;
  AppSettings get settings => _settings;
  DeviceConnectionState get connectionState => _connectionState;
  int get smoothedVsi => _smoothedVsi;
  TimerState get timerState => _timerState;
  Duration get timerDuration => _timerDuration;
  FlightStats? get lastFlightStats => _lastFlightStats;
  LoggingService get loggingService => _loggingService;
  SerialService get serialService => _serialService;

  FlightDataProvider() {
    _init();
  }

  Future<void> _init() async {
    // Load settings
    _settings = await _settingsService.load();
    notifyListeners();

    // Listen to serial data
    _dataSub = _serialService.dataStream.listen(_onData);
    _connSub = _serialService.connectionStream.listen(_onConnectionChange);

    // Start connection
    await _serialService.connect();
  }

  void _onData(FlightData data) {
    _currentData = data;

    // Apply pitch offset from calibration
    _displayData = data.withPitchOffset(_settings.effectivePitchOffset);

    // VSI smoothing (3-sample rolling average)
    _vsiBuffer.add(data.vsi);
    if (_vsiBuffer.length > 3) _vsiBuffer.removeAt(0);
    _smoothedVsi = _vsiBuffer.isEmpty
        ? 0
        : (_vsiBuffer.reduce((a, b) => a + b) / _vsiBuffer.length).round();

    // Auto timer logic
    if (_settings.timerMode == TimerMode.auto) {
      _handleAutoTimer(data);
    }

    // Data logging (downsample to 1Hz)
    _logTickCounter++;
    if (_logTickCounter >= 10 && _loggingService.isLogging) {
      _logTickCounter = 0;
      _loggingService.logData(data);
    }

    notifyListeners();
  }

  void _onConnectionChange(DeviceConnectionState state) {
    _connectionState = state;
    if (state == DeviceConnectionState.disconnected && _timerState == TimerState.running) {
      // Pause timer on disconnect
    }
    notifyListeners();
  }

  void _handleAutoTimer(FlightData data) {
    if (_timerState == TimerState.stopped && data.groundspeed >= _settings.autoStartThreshold) {
      startTimer();
    } else if (_timerState == TimerState.running && data.groundspeed < _settings.autoStopThreshold) {
      _belowThresholdSeconds++;
      if (_belowThresholdSeconds >= _settings.autoStopDelay * 10) {
        // 10Hz data, so multiply by 10
        stopTimer();
      }
    } else if (_timerState == TimerState.running) {
      _belowThresholdSeconds = 0;
    }
  }

  // Timer controls
  void startTimer() {
    if (_timerState == TimerState.running) return;
    _timerState = TimerState.running;
    _timerStartTime = DateTime.now();
    _belowThresholdSeconds = 0;

    // Start logging
    if (_settings.loggingEnabled) {
      _loggingService.startLog();
    }

    _timerTick = Timer.periodic(const Duration(seconds: 1), (_) {
      _timerDuration = DateTime.now().difference(_timerStartTime!);
      notifyListeners();
    });
    notifyListeners();
  }

  Future<void> stopTimer() async {
    if (_timerState != TimerState.running) return;
    _timerTick?.cancel();
    _timerState = TimerState.stoppedWithTime;

    // Stop logging and get stats
    if (_loggingService.isLogging) {
      _lastFlightStats = await _loggingService.stopLog();
    }

    notifyListeners();
  }

  void resetTimer() {
    _timerTick?.cancel();
    _timerState = TimerState.stopped;
    _timerDuration = Duration.zero;
    _timerStartTime = null;
    _lastFlightStats = null;
    notifyListeners();
  }

  // Settings
  Future<void> updateSettings(AppSettings newSettings) async {
    _settings = newSettings;
    await _settingsService.save(newSettings);
    // Re-apply pitch offset to current data
    _displayData = _currentData.withPitchOffset(_settings.effectivePitchOffset);
    notifyListeners();
  }

  Future<void> updateQnh(double qnh) async {
    await updateSettings(_settings.copyWith(qnh: qnh));
  }

  // Compass calibration command
  Future<void> sendCompassCalibration(
      double hardX, double hardY, double hardZ) async {
    await _serialService.sendCommand({
      'cmd': 'set_mag_cal',
      'hard_x': hardX,
      'hard_y': hardY,
      'hard_z': hardZ,
      'soft_xx': 1.0,
      'soft_xy': 0.0,
      'soft_yx': 0.0,
      'soft_yy': 1.0,
    });
  }

  @override
  void dispose() {
    _dataSub?.cancel();
    _connSub?.cancel();
    _timerTick?.cancel();
    _logTimer?.cancel();
    _serialService.dispose();
    _loggingService.dispose();
    super.dispose();
  }
}

enum TimerState {
  stopped,
  running,
  stoppedWithTime,
}
