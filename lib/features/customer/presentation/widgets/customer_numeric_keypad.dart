import 'package:flutter/material.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';

/// Interactive 3x4 OTP numeric keypad matching Stitch U05.
class CustomerNumericKeypad extends StatelessWidget {
  const CustomerNumericKeypad({
    super.key,
    required this.onDigitTap,
    required this.onBackspaceTap,
    this.onBiometricTap,
  });

  final ValueChanged<String> onDigitTap;
  final VoidCallback onBackspaceTap;
  final VoidCallback? onBiometricTap;

  static const List<_KeypadItem> _keys = [
    _KeypadItem(digit: '1', subLabel: ''),
    _KeypadItem(digit: '2', subLabel: 'ABC'),
    _KeypadItem(digit: '3', subLabel: 'DEF'),
    _KeypadItem(digit: '4', subLabel: 'GHI'),
    _KeypadItem(digit: '5', subLabel: 'JKL'),
    _KeypadItem(digit: '6', subLabel: 'MNO'),
    _KeypadItem(digit: '7', subLabel: 'PQRS'),
    _KeypadItem(digit: '8', subLabel: 'TUV'),
    _KeypadItem(digit: '9', subLabel: 'WXYZ'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: CustomerColors.surfacePanel,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int row = 0; row < 3; row++) ...[
            Row(
              children: [
                for (int col = 0; col < 3; col++) ...[
                  Expanded(
                    child: _DigitKeyButton(
                      digit: _keys[row * 3 + col].digit,
                      subLabel: _keys[row * 3 + col].subLabel,
                      onTap: () => onDigitTap(_keys[row * 3 + col].digit),
                    ),
                  ),
                  if (col < 2) const SizedBox(width: 6),
                ],
              ],
            ),
            const SizedBox(height: 6),
          ],
          Row(
            children: [
              Expanded(
                child: Semantics(
                  button: true,
                  label: 'Biometric autofill',
                  child: InkWell(
                    onTap: onBiometricTap,
                    borderRadius: BorderRadius.circular(8),
                    child: const SizedBox(
                      height: 56,
                      child: Center(
                        child: Icon(
                          Icons.fingerprint_rounded,
                          size: 22,
                          color: CustomerColors.textMuted,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _DigitKeyButton(
                  digit: '0',
                  subLabel: '+',
                  onTap: () => onDigitTap('0'),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Semantics(
                  button: true,
                  label: 'Backspace',
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      onTap: onBackspaceTap,
                      borderRadius: BorderRadius.circular(8),
                      child: const SizedBox(
                        height: 56,
                        child: Center(
                          child: Icon(
                            Icons.backspace_outlined,
                            size: 24,
                            color: CustomerColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeypadItem {
  const _KeypadItem({required this.digit, required this.subLabel});
  final String digit;
  final String subLabel;
}

class _DigitKeyButton extends StatelessWidget {
  const _DigitKeyButton({
    required this.digit,
    required this.subLabel,
    required this.onTap,
  });

  final String digit;
  final String subLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CustomerColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          height: 56,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                digit,
                style: CustomerTypography.headlineSm(
                  color: CustomerColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subLabel.isEmpty ? ' ' : subLabel,
                style: CustomerTypography.labelSm(
                  color: CustomerColors.textMuted,
                  fontWeight: FontWeight.w700,
                ).copyWith(fontSize: 10, height: 1.1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
