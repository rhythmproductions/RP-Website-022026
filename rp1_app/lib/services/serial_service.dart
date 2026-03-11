import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../models/flight_data.dart';

/// Manages USB serial connection to the RP-1 hardware.
/// Uses platform-specific serial packages under the hood.
class SerialService {
  final StreamController<FlightData> _dataController =
      StreamController<FlightData>.broadcast();
  final StreamController<DeviceConnectionState> _connectionController =
      StreamController<DeviceConnectionState>.broadcast();

  Stream<FlightData> get dataStream => _dataController.stream;
  Stream<DeviceConnectionState> get connectionStream => _connectionController.stream;

  DeviceConnectionState _state = DeviceConnectionState.disconnected;
  DeviceConnectionState get state => _state;

  Timer? _reconnectTimer;
  Timer? _timeoutTimer;
  String _buffer = '';
  bool _disposed = false;

  /// Simulated data for development/testing when no hardware is connected.
  Timer? _simulationTimer;
  bool _isSimulating = false;

  void startSimulation() {
    _isSimulating = true;
    _state = DeviceConnectionState.connected;
    _connectionController.add(_state);

    double simRoll = 0;
    double simPitch = 1.1;
    double simHeading = 46.0;
    int simAlt = 5207;
    int tick = 0;

    _simulationTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      tick++;
      // Gentle oscillation for demo
      simRoll = 2.0 * (tick % 200 < 100 ? (tick % 100) / 50.0 - 1.0 : 1.0 - (tick % 100) / 50.0);
      simPitch = 1.1 + 0.5 * (tick % 300 < 150 ? (tick % 150) / 75.0 - 1.0 : 1.0 - (tick % 150) / 75.0);
      simHeading += 0.1;
      if (simHeading >= 360) simHeading -= 360;
      simAlt += (tick % 100 < 50) ? 1 : -1;

      final data = FlightData(
        roll: simRoll,
        pitch: simPitch,
        yaw: simHeading,
        heading: simHeading.round() % 360,
        altBaro: simAlt,
        vsi: 120,
        groundspeed: 48.3,
        lat: 50.452100,
        lon: -119.342100,
        gpsFix: 3,
        gpsSats: 8,
        gLoad: 1.02,
        slip: simRoll * -0.05,
        baroRaw: 101325,
        batteryPct: 87,
        magMode: 1,
        utcTime: '21:42:33',
        utcDate: '2026-03-10',
        firmwareVer: '1.0.0',
        timestamp: tick * 100,
      );
      _dataController.add(data);
      _resetTimeout();
    });
  }

  void stopSimulation() {
    _simulationTimer?.cancel();
    _simulationTimer = null;
    _isSimulating = false;
  }

  /// Attempt to connect to the RP-1 hardware via USB serial.
  /// On platforms without USB support or when no device is found,
  /// falls back to simulation mode.
  Future<void> connect() async {
    try {
      _state = DeviceConnectionState.connecting;
      _connectionController.add(_state);

      // Platform-specific USB serial connection would go here.
      // For now, we start simulation mode for development.
      // In production, this would use usb_serial (Android) or
      // flutter_libserialport (iOS).
      if (Platform.isAndroid || Platform.isIOS) {
        await _connectPlatformSerial();
      } else {
        // Desktop/web: use simulation
        startSimulation();
      }
    } catch (e) {
      _state = DeviceConnectionState.disconnected;
      _connectionController.add(_state);
      _scheduleReconnect();
    }
  }

  Future<void> _connectPlatformSerial() async {
    // Placeholder for platform-specific USB serial connection.
    // Android: usb_serial package
    // iOS: flutter_libserialport package
    // Baud rate: 115200
    // Data format: newline-delimited JSON
    //
    // When implemented:
    // 1. Enumerate USB devices
    // 2. Find RP-1 device (by VID/PID or name)
    // 3. Open serial port at 115200 baud
    // 4. Listen for incoming data
    // 5. Parse newline-delimited JSON
    // 6. Emit FlightData objects on _dataController

    // For development, fall back to simulation
    startSimulation();
  }

  void _processIncomingData(List<int> rawData) {
    _buffer += utf8.decode(rawData, allowMalformed: true);

    while (_buffer.contains('\n')) {
      final newlineIndex = _buffer.indexOf('\n');
      final line = _buffer.substring(0, newlineIndex).trim();
      _buffer = _buffer.substring(newlineIndex + 1);

      if (line.isNotEmpty) {
        try {
          final json = jsonDecode(line) as Map<String, dynamic>;
          final data = FlightData.fromJson(json);
          _dataController.add(data);
          _resetTimeout();
        } catch (e) {
          // Skip malformed JSON lines
        }
      }
    }
  }

  void _resetTimeout() {
    _timeoutTimer?.cancel();
    _timeoutTimer = Timer(const Duration(seconds: 2), () {
      if (_state == DeviceConnectionState.connected) {
        _state = DeviceConnectionState.timeout;
        _connectionController.add(_state);
      }
    });
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 2), () {
      if (!_disposed) connect();
    });
  }

  /// Send a command to the RP-1 hardware via serial.
  Future<void> sendCommand(Map<String, dynamic> command) async {
    final json = jsonEncode(command);
    // In production, write to serial port:
    // serialPort.write(utf8.encode('$json\n'));
    // For simulation, just log it
    // ignore: avoid_print
    print('RP-1 CMD: $json');
  }

  void disconnect() {
    stopSimulation();
    _reconnectTimer?.cancel();
    _timeoutTimer?.cancel();
    _state = DeviceConnectionState.disconnected;
    _connectionController.add(_state);
  }

  void dispose() {
    _disposed = true;
    disconnect();
    _dataController.close();
    _connectionController.close();
  }
}

enum DeviceConnectionState {
  disconnected,
  connecting,
  connected,
  timeout,
}
