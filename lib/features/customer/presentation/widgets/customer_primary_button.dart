import 'package:flutter/material.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';

/// Primary 56dp action button styled to match Stitch U02–U06 CTAs.
class CustomerPrimaryButton extends StatelessWidget {
  const CustomerPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enabled = true,
    this.isLoading = false,
    this.backgroundColor = CustomerColors.primary,
    this.showArrow = true,
    this.textStyle,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool isLoading;
  final Color backgroundColor;
  final bool showArrow;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final bool active = enabled && !isLoading && onPressed != null;
    final Color bg = active
        ? backgroundColor
        : CustomerColors.surfaceContainerHigh;
    final Color fg = active ? CustomerColors.onPrimary : CustomerColors.outline;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        elevation: active ? 4 : 0,
        shadowColor: backgroundColor.withValues(alpha: 0.28),
        child: InkWell(
          onTap: active ? onPressed : null,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                if (isLoading) ...[
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation<Color>(fg),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: (textStyle ?? CustomerTypography.labelLg()).copyWith(
                      color: fg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (showArrow && !isLoading) ...[
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 20, color: fg),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
