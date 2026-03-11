import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../providers/flight_data_provider.dart';

/// Flight timer button with three states: stopped, running, stopped-with-time.
class FlightTimerWidget extends StatefulWidget {
  final TimerState timerState;
  final Duration duration;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const FlightTimerWidget({
    super.key,
    required this.timerState,
    required this.duration,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  State<FlightTimerWidget> createState() => _FlightTimerWidgetState();
}

class _FlightTimerWidgetState extends State<FlightTimerWidget> {
  bool _isLongPressing = false;
  DateTime? _longPressStart;

  String get _formattedTime {
    final hours = widget.duration.inHours.toString().padLeft(2, '0');
    final minutes = (widget.duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (widget.duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  String get _modeLabel {
    switch (widget.timerState) {
      case TimerState.stopped:
        return 'AUTO · TAP TO START';
      case TimerState.running:
        return 'RUNNING · TAP TO STOP';
      case TimerState.stoppedWithTime:
        return 'STOPPED · HOLD 3s TO RESET';
    }
  }

  Color get _borderColor {
    switch (widget.timerState) {
      case TimerState.stopped:
        return RP1Colors.timerBorderActive;
      case TimerState.running:
        return RP1Colors.timerBorderActive;
      case TimerState.stoppedWithTime:
        return RP1Colors.timerBorderStopped;
    }
  }

  Color get _timeColor {
    switch (widget.timerState) {
      case TimerState.stopped:
        return RP1Colors.warningYellow;
      case TimerState.running:
        return RP1Colors.activeGreen;
      case TimerState.stoppedWithTime:
        return RP1Colors.warningYellow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.timerState != TimerState.stoppedWithTime) {
          widget.onTap();
        }
      },
      onLongPressStart: (_) {
        if (widget.timerState == TimerState.stoppedWithTime) {
          _isLongPressing = true;
          _longPressStart = DateTime.now();
        }
      },
      onLongPressEnd: (_) {
        if (_isLongPressing && _longPressStart != null) {
          final held = DateTime.now().difference(_longPressStart!);
          if (held.inSeconds >= 3) {
            widget.onLongPress();
          }
        }
        _isLongPressing = false;
        _longPressStart = null;
      },
      child: Container(
        decoration: BoxDecoration(
          color: RP1Colors.timerBackground,
          border: Border.all(color: _borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _modeLabel,
              style: TextStyle(
                color: RP1Colors.tickMajor,
                fontSize: 9,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formattedTime,
              style: TextStyle(
                color: _timeColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                fontFamily: 'RobotoMono',
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'FLIGHT TIMER',
              style: TextStyle(
                color: RP1Colors.tickMajor,
                fontSize: 8,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
