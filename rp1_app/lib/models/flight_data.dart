/// Represents a single data packet from the RP-1 hardware.
class FlightData {
  final double roll;
  final double pitch;
  final double yaw;
  final int heading;
  final int altBaro;
  final int vsi;
  final double groundspeed;
  final double lat;
  final double lon;
  final int gpsFix;
  final int gpsSats;
  final double gLoad;
  final double slip;
  final int baroRaw;
  final int batteryPct;
  final int magMode;
  final String? utcTime;
  final String? utcDate;
  final String firmwareVer;
  final int timestamp;

  const FlightData({
    this.roll = 0.0,
    this.pitch = 0.0,
    this.yaw = 0.0,
    this.heading = 0,
    this.altBaro = 0,
    this.vsi = 0,
    this.groundspeed = 0.0,
    this.lat = 0.0,
    this.lon = 0.0,
    this.gpsFix = 0,
    this.gpsSats = 0,
    this.gLoad = 1.0,
    this.slip = 0.0,
    this.baroRaw = 101325,
    this.batteryPct = 100,
    this.magMode = 1,
    this.utcTime,
    this.utcDate,
    this.firmwareVer = '0.0.0',
    this.timestamp = 0,
  });

  factory FlightData.fromJson(Map<String, dynamic> json) {
    return FlightData(
      roll: (json['roll'] as num?)?.toDouble() ?? 0.0,
      pitch: (json['pitch'] as num?)?.toDouble() ?? 0.0,
      yaw: (json['yaw'] as num?)?.toDouble() ?? 0.0,
      heading: (json['heading'] as num?)?.toInt() ?? 0,
      altBaro: (json['alt_baro'] as num?)?.toInt() ?? 0,
      vsi: (json['vsi'] as num?)?.toInt() ?? 0,
      groundspeed: (json['groundspeed'] as num?)?.toDouble() ?? 0.0,
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lon: (json['lon'] as num?)?.toDouble() ?? 0.0,
      gpsFix: (json['gps_fix'] as num?)?.toInt() ?? 0,
      gpsSats: (json['gps_sats'] as num?)?.toInt() ?? 0,
      gLoad: (json['g_load'] as num?)?.toDouble() ?? 1.0,
      slip: (json['slip'] as num?)?.toDouble() ?? 0.0,
      baroRaw: (json['baro_raw'] as num?)?.toInt() ?? 101325,
      batteryPct: (json['battery_pct'] as num?)?.toInt() ?? 100,
      magMode: (json['mag_mode'] as num?)?.toInt() ?? 1,
      utcTime: json['utc_time'] as String?,
      utcDate: json['utc_date'] as String?,
      firmwareVer: json['firmware_ver'] as String? ?? '0.0.0',
      timestamp: (json['timestamp'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'roll': roll,
        'pitch': pitch,
        'yaw': yaw,
        'heading': heading,
        'alt_baro': altBaro,
        'vsi': vsi,
        'groundspeed': groundspeed,
        'lat': lat,
        'lon': lon,
        'gps_fix': gpsFix,
        'gps_sats': gpsSats,
        'g_load': gLoad,
        'slip': slip,
        'baro_raw': baroRaw,
        'battery_pct': batteryPct,
        'mag_mode': magMode,
        'utc_time': utcTime,
        'utc_date': utcDate,
        'firmware_ver': firmwareVer,
        'timestamp': timestamp,
      };

  /// Returns a copy with pitch offset applied (for level calibration).
  FlightData withPitchOffset(double offset) {
    return FlightData(
      roll: roll,
      pitch: pitch - offset,
      yaw: yaw,
      heading: heading,
      altBaro: altBaro,
      vsi: vsi,
      groundspeed: groundspeed,
      lat: lat,
      lon: lon,
      gpsFix: gpsFix,
      gpsSats: gpsSats,
      gLoad: gLoad,
      slip: slip,
      baroRaw: baroRaw,
      batteryPct: batteryPct,
      magMode: magMode,
      utcTime: utcTime,
      utcDate: utcDate,
      firmwareVer: firmwareVer,
      timestamp: timestamp,
    );
  }
}
