# RP-1 — Glass Cockpit Flight Instrument Display

**Rhythm Aviation · RP-1**

A cross-platform Flutter application providing a full EFIS-style glass cockpit instrument display for ultralight aircraft, powered parachutes (PPC), and experimental homebuilt aircraft. The app receives real-time flight data from the RP-1 brain box via a wired USB-C connection (USB CDC-ACM serial) and renders a high-contrast, sunlight-readable instrument panel.

> **FOR SITUATIONAL AWARENESS ONLY.** NOT CERTIFIED. NOT FOR PRIMARY NAVIGATION OR ATTITUDE REFERENCE. NOT FAA OR TRANSPORT CANADA APPROVED. USE AT YOUR OWN RISK.

---

## Features

- **Attitude Indicator** — Full AI with pitch ladder, bank angle arc, and aircraft symbol (60fps smooth animation)
- **Airspeed Tape** — Vertical scrolling tape showing GPS groundspeed (IAS when pitot connected)
- **Altitude Tape** — Barometric altitude from MS5611 sensor with QNH correction
- **Heading Tape** — Scrolling compass tape with fixed lubber line and heading box
- **Slip/Skid Indicator** — Ball-in-tube inclinometer with 2-minute turn markers
- **Flight Timer** — Manual and auto modes with configurable speed thresholds
- **Data Logging** — CSV flight logs with automatic recording and flight summary statistics
- **Compass Calibration Wizard** — Multi-step hard-iron/soft-iron compensation
- **Level Calibration** — Ground and in-flight pitch reference calibration
- **Settings** — Full configuration for units, display, navigation, altimeter, and timer

---

## Screens

| Screen | Description |
|--------|-------------|
| Main Instrument Display | Default screen — full EFIS layout with all instruments |
| Settings | Complete configuration panel with all options |
| Compass Calibration Wizard | 3-step wizard for magnetometer calibration |
| Level Calibration | Ground and flight level pitch reference capture |

---

## Building

### Prerequisites

- Flutter SDK (latest stable, 3.27+)
- Xcode (for iOS builds)
- Android Studio (for Android builds)
- USB-C cable for RP-1 hardware connection

### Clone and Build

```bash
git clone https://github.com/rhythmproductions/RP-Website-022026.git
cd RP-Website-022026/rp1_app
flutter pub get
```

### Android

```bash
flutter build apk --release
# or for a specific device:
flutter run -d <device_id>
```

### iOS

```bash
cd ios && pod install && cd ..
flutter build ios --release
# or for a connected device:
flutter run -d <device_id>
```

---

## Connecting the RP-1 Hardware

The RP-1 brain box communicates via USB-C using the CDC-ACM serial protocol at **115200 baud**. The data format is newline-delimited JSON at 10Hz (every 100ms).

### Android USB Setup

Android requires USB host mode support. The app automatically handles USB permission requests when the RP-1 device is connected.

The USB device filter is configured in:
```
android/app/src/main/res/xml/device_filter.xml
```

To customize for your specific hardware, update the `vendor-id` and `product-id` attributes:
```xml
<usb-device vendor-id="YOUR_VID" product-id="YOUR_PID" />
```

The AndroidManifest.xml already includes:
- `android.hardware.usb.host` feature requirement
- USB device attached intent filter
- Device filter metadata

### iOS USB Accessory Setup

For iOS, USB accessory access requires additional entitlements. Add the following to your iOS entitlements file:

1. In Xcode, open `Runner.entitlements`
2. Add the `com.apple.developer.usb` entitlement
3. Configure your USB accessory protocol string to match the RP-1 device

The `flutter_libserialport` package handles the serial communication on iOS.

---

## Data Protocol

### JSON Packet Structure

Every packet from the RP-1 hardware:

```json
{
  "roll": -2.3,
  "pitch": 1.1,
  "yaw": 46.2,
  "heading": 46,
  "alt_baro": 2450,
  "vsi": 120,
  "groundspeed": 48.3,
  "lat": 50.452100,
  "lon": -119.342100,
  "gps_fix": 3,
  "gps_sats": 8,
  "g_load": 1.02,
  "slip": -0.8,
  "baro_raw": 101325,
  "battery_pct": 87,
  "mag_mode": 1,
  "utc_time": "21:42:33",
  "utc_date": "2026-03-10",
  "firmware_ver": "1.0.0",
  "timestamp": 1234567890
}
```

### Field Reference

| Field | Type | Units | Range | Notes |
|-------|------|-------|-------|-------|
| roll | float | degrees | -180 to +180 | Positive = right bank |
| pitch | float | degrees | -90 to +90 | Positive = nose up |
| yaw | float | degrees | 0 to 360 | True heading from gyro |
| heading | int | degrees | 0 to 360 | Magnetic or gyro heading |
| alt_baro | int | feet | -1000 to 99999 | QNH-corrected barometric altitude |
| vsi | int | fpm | -9999 to +9999 | Vertical speed |
| groundspeed | float | knots | 0 to 999 | GPS groundspeed |
| lat | float | decimal deg | -90 to +90 | GPS latitude |
| lon | float | decimal deg | -180 to +180 | GPS longitude |
| gps_fix | int | — | 0–3 | 0=no fix, 2=2D, 3=3D |
| gps_sats | int | — | 0–99 | Satellites used |
| g_load | float | G | 0 to 99 | Vertical G-load |
| slip | float | normalized | -1.0 to +1.0 | Lateral acceleration |
| baro_raw | int | Pa | — | Raw pressure |
| battery_pct | int | % | 0–100 | Battery percentage |
| mag_mode | int | — | 0 or 1 | 0=gyro, 1=compass |
| utc_time | string | HH:MM:SS | — | GPS UTC time |
| utc_date | string | YYYY-MM-DD | — | GPS UTC date |
| firmware_ver | string | — | — | Firmware version |
| timestamp | int | ms | — | Milliseconds since boot |

---

## Data Logging

Flight logs are saved as CSV files in the app documents directory.

**Filename format:** `RP1_YYYYMMDD_HHMMSS.csv`

**CSV columns:**
```
timestamp_utc,lat,lon,alt_baro_ft,groundspeed_kts,heading_deg,roll_deg,pitch_deg,vsi_fpm,g_load,gps_sats,battery_pct
```

Data is downsampled from 10Hz to 1Hz for logging.

---

## Project Structure

```
rp1_app/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── models/
│   │   ├── flight_data.dart         # Flight data packet model
│   │   └── app_settings.dart        # Settings model
│   ├── providers/
│   │   └── flight_data_provider.dart # Central state management
│   ├── screens/
│   │   ├── main_display_screen.dart  # Screen 1: Main instruments
│   │   ├── settings_screen.dart      # Screen 2: Settings
│   │   ├── compass_calibration_screen.dart # Screen 3: Compass wizard
│   │   └── level_calibration_screen.dart   # Screen 4: Level calibration
│   ├── services/
│   │   ├── serial_service.dart       # USB serial communication
│   │   ├── logging_service.dart      # CSV data logging
│   │   └── settings_service.dart     # Settings persistence
│   ├── utils/
│   │   └── colors.dart              # RP-1 color constants
│   └── widgets/
│       ├── airspeed_tape.dart       # ASI tape instrument
│       ├── altitude_tape.dart       # Altimeter tape instrument
│       ├── attitude_indicator.dart  # AI with pitch/roll
│       ├── bottom_section.dart      # Bottom readouts and status
│       ├── flight_summary_popup.dart # Post-flight summary
│       ├── flight_timer.dart        # Timer button widget
│       ├── heading_tape.dart        # Heading tape instrument
│       ├── qnh_modal.dart           # QNH entry numpad
│       ├── slip_skid_indicator.dart  # Inclinometer
│       └── top_bar.dart             # Top bar with GS, heading, SAT, time
├── android/
│   └── app/src/main/
│       ├── AndroidManifest.xml      # USB permissions configured
│       └── res/xml/device_filter.xml # USB device filter
├── fonts/
│   ├── RobotoMono-Regular.ttf       # Monospace font for timer
│   └── RobotoMono-Bold.ttf
├── pubspec.yaml                     # Dependencies
└── test/
    └── widget_test.dart             # Unit tests
```

---

## Development Mode

When no RP-1 hardware is connected, the app runs in **simulation mode** with gently oscillating demo data. This allows development and testing without physical hardware.

---

## License

Proprietary — Rhythm Aviation. All rights reserved.
