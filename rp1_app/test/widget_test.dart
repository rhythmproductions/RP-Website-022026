import 'package:flutter_test/flutter_test.dart';
import 'package:rp1/models/flight_data.dart';

void main() {
  test('FlightData can be created from JSON', () {
    final json = {
      'roll': -2.3,
      'pitch': 1.1,
      'yaw': 46.2,
      'heading': 46,
      'alt_baro': 2450,
      'vsi': 120,
      'groundspeed': 48.3,
      'lat': 50.452100,
      'lon': -119.342100,
      'gps_fix': 3,
      'gps_sats': 8,
      'g_load': 1.02,
      'slip': -0.8,
      'baro_raw': 101325,
      'battery_pct': 87,
      'mag_mode': 1,
      'utc_time': '21:42:33',
      'utc_date': '2026-03-10',
      'firmware_ver': '1.0.0',
      'timestamp': 1234567890,
    };

    final data = FlightData.fromJson(json);
    expect(data.roll, -2.3);
    expect(data.pitch, 1.1);
    expect(data.heading, 46);
    expect(data.altBaro, 2450);
    expect(data.gpsSats, 8);
    expect(data.firmwareVer, '1.0.0');
  });

  test('FlightData pitch offset works correctly', () {
    const data = FlightData(pitch: 5.0);
    final adjusted = data.withPitchOffset(2.0);
    expect(adjusted.pitch, 3.0);
  });
}
