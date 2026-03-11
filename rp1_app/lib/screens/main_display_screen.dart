import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flight_data_provider.dart';
import '../models/app_settings.dart';
import '../utils/colors.dart';
import '../widgets/top_bar.dart';
import '../widgets/airspeed_tape.dart';
import '../widgets/altitude_tape.dart';
import '../widgets/attitude_indicator.dart';
import '../widgets/bottom_section.dart';
import '../widgets/qnh_modal.dart';
import '../widgets/flight_summary_popup.dart';
import 'settings_screen.dart';

/// Screen 1: Main Instrument Display — the default screen.
class MainDisplayScreen extends StatefulWidget {
  const MainDisplayScreen({super.key});

  @override
  State<MainDisplayScreen> createState() => _MainDisplayScreenState();
}

class _MainDisplayScreenState extends State<MainDisplayScreen> {
  bool _showFlightSummary = false;

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  void _openQnhModal() {
    final provider = context.read<FlightDataProvider>();
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (_) => QnhModal(
        currentQnh: provider.settings.qnh,
        isInHg: provider.settings.baroUnit == BaroUnit.inHg,
        onConfirm: (qnh) => provider.updateQnh(qnh),
      ),
    );
  }

  void _onTimerTap() {
    final provider = context.read<FlightDataProvider>();
    if (provider.timerState == TimerState.stopped) {
      provider.startTimer();
    } else if (provider.timerState == TimerState.running) {
      provider.stopTimer().then((_) {
        if (provider.lastFlightStats != null) {
          setState(() => _showFlightSummary = true);
        }
      });
    }
  }

  void _onTimerLongPress() {
    context.read<FlightDataProvider>().resetTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RP1Colors.screenBackground,
      body: Consumer<FlightDataProvider>(
        builder: (context, provider, _) {
          final data = provider.displayData;
          final settings = provider.settings;

          return Stack(
            children: [
              Column(
                children: [
                  // Top bar
                  TopBar(
                    data: data,
                    onSettingsTap: _openSettings,
                  ),
                  // Middle section: ASI | AI | ALT
                  Expanded(
                    child: Row(
                      children: [
                        // Left: Airspeed tape
                        AirspeedTape(
                          airspeed: data.groundspeed,
                          unit: _speedUnit(settings),
                        ),
                        // Center: Attitude indicator
                        Expanded(
                          child: AttitudeIndicator(
                            roll: data.roll,
                            pitch: data.pitch,
                            gLoad: data.gLoad,
                            connectionState: provider.connectionState,
                          ),
                        ),
                        // Right: Altitude tape
                        AltitudeTape(
                          altitude: data.altBaro,
                          unit: _altUnit(settings),
                        ),
                      ],
                    ),
                  ),
                  // Bottom section
                  BottomSection(
                    data: data,
                    smoothedVsi: provider.smoothedVsi,
                    settings: settings,
                    timerState: provider.timerState,
                    timerDuration: provider.timerDuration,
                    onTimerTap: _onTimerTap,
                    onTimerLongPress: _onTimerLongPress,
                    onQnhTap: _openQnhModal,
                  ),
                ],
              ),
              // Flight summary overlay
              if (_showFlightSummary && provider.lastFlightStats != null)
                Container(
                  color: Colors.black.withOpacity(0.7),
                  child: FlightSummaryPopup(
                    stats: provider.lastFlightStats!,
                    onShareLog: () {
                      // Share log file via native share sheet
                      setState(() => _showFlightSummary = false);
                      provider.resetTimer();
                    },
                    onDismiss: () {
                      setState(() => _showFlightSummary = false);
                      provider.resetTimer();
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  String _speedUnit(AppSettings s) {
    switch (s.speedUnit) {
      case SpeedUnit.knots:
        return 'kts';
      case SpeedUnit.mph:
        return 'mph';
      case SpeedUnit.kmh:
        return 'km/h';
    }
  }

  String _altUnit(AppSettings s) {
    switch (s.altitudeUnit) {
      case AltitudeUnit.feet:
        return 'ft';
      case AltitudeUnit.metres:
        return 'm';
    }
  }
}
