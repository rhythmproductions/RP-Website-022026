import 'package:flutter/material.dart';
import '../utils/colors.dart';

/// QNH entry modal with numpad for setting altimeter pressure.
class QnhModal extends StatefulWidget {
  final double currentQnh;
  final bool isInHg; // true = inches Hg, false = hPa
  final Function(double qnh) onConfirm;

  const QnhModal({
    super.key,
    required this.currentQnh,
    required this.isInHg,
    required this.onConfirm,
  });

  @override
  State<QnhModal> createState() => _QnhModalState();
}

class _QnhModalState extends State<QnhModal> {
  String _input = '';
  late bool _isInHg;

  @override
  void initState() {
    super.initState();
    _isInHg = widget.isInHg;
  }

  String get _placeholder => _isInHg ? '_ _. _ _' : '_ _ _ _';

  String get _unitLabel => _isInHg
      ? 'INCHES HG · TAP TO SWITCH HPA'
      : 'HECTOPASCALS · TAP TO SWITCH IN';

  void _onKey(String key) {
    setState(() {
      if (key == '⌫') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);
        }
      } else if (key == '.') {
        if (!_input.contains('.') && _input.isNotEmpty) {
          _input += '.';
        }
      } else {
        if (_input.length < 7) {
          _input += key;
        }
      }
    });
  }

  void _onConfirm() {
    if (_input.isEmpty) return;
    double? value = double.tryParse(_input);
    if (value == null) return;

    // Convert to inHg if entered in hPa
    if (!_isInHg) {
      value = value / 33.8639;
    }

    widget.onConfirm(value);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.85),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Text(
              'SET ALTIMETER',
              style: TextStyle(
                color: RP1Colors.tickMajor,
                fontSize: 14,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 16),
            // Display box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              decoration: BoxDecoration(
                color: RP1Colors.barBackground,
                border: Border.all(color: RP1Colors.inactiveText, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _input.isEmpty ? _placeholder : _input,
                style: TextStyle(
                  color: _input.isEmpty ? RP1Colors.inactiveText : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 48,
                  letterSpacing: 4,
                  fontFamily: 'RobotoMono',
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Unit toggle
            GestureDetector(
              onTap: () => setState(() => _isInHg = !_isInHg),
              child: Text(
                _unitLabel,
                style: TextStyle(
                  color: RP1Colors.tickMajor,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Numpad
            _buildNumpad(),
            const SizedBox(height: 16),
            // Action buttons
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildActionButton(
                  '✓ CONFIRM',
                  const Color(0xFF006622),
                  RP1Colors.activeGreen,
                  _onConfirm,
                ),
                const SizedBox(width: 16),
                _buildActionButton(
                  '✕ CANCEL',
                  const Color(0xFF330000),
                  RP1Colors.alertRed,
                  () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumpad() {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['.', '0', '⌫'],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: keys.map((row) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: row.map((key) {
            final isBackspace = key == '⌫';
            return Padding(
              padding: const EdgeInsets.all(3),
              child: Material(
                color: RP1Colors.borderSubtle,
                borderRadius: BorderRadius.circular(6),
                child: InkWell(
                  onTap: () => _onKey(key),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    width: 70,
                    height: 56,
                    decoration: BoxDecoration(
                      border: Border.all(color: RP1Colors.borderDark, width: 1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      key,
                      style: TextStyle(
                        color: isBackspace ? const Color(0xFFFF6666) : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget _buildActionButton(
      String label, Color bgColor, Color borderColor, VoidCallback onTap) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: borderColor,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
