import 'package:flutter/material.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/models/customer_auth_models.dart';

/// Account classification selector cards for U06 - Account Profile Setup.
class CustomerAccountClassificationCard extends StatelessWidget {
  const CustomerAccountClassificationCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.tags,
    required this.selected,
    required this.onTap,
    this.recommended = false,
  });

  final String title;
  final String description;
  final IconData icon;
  final List<String> tags;
  final bool selected;
  final VoidCallback onTap;
  final bool recommended;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: selected ? 1.0 : 0.84,
        child: Container(
          decoration: BoxDecoration(
            color: CustomerColors.surfacePanel,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: selected ? 0.08 : 0.04),
                blurRadius: selected ? 12 : 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (recommended)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: const BoxDecoration(
                      color: CustomerColors.primaryContainer,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 13,
                          color: CustomerColors.onPrimary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'RECOMMENDED',
                          style: CustomerTypography.labelSm(
                            color: CustomerColors.onPrimary,
                          ).copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: selected
                            ? CustomerColors.primaryFixed
                            : CustomerColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        icon,
                        size: 22,
                        color: selected
                            ? CustomerColors.onPrimaryFixed
                            : CustomerColors.textMuted,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: recommended ? 36 : 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: CustomerTypography.headlineSm(
                                color: selected && recommended
                                    ? CustomerColors.primaryContainer
                                    : CustomerColors.onSurface,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              description,
                              style: CustomerTypography.bodySm(
                                color: selected
                                    ? CustomerColors.onSurface
                                    : CustomerColors.textMuted,
                                fontWeight: selected
                                    ? FontWeight.w500
                                    : FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: List.generate(tags.length, (idx) {
                                final bool highlightPill =
                                    selected && recommended && idx == 0;
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: highlightPill
                                        ? CustomerColors.primaryFixed
                                        : CustomerColors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (highlightPill) ...[
                                        Container(
                                          width: 6,
                                          height: 6,
                                          decoration: const BoxDecoration(
                                            color:
                                                CustomerColors.primaryContainer,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                      ],
                                      Flexible(
                                        child: Text(
                                          tags[idx],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: CustomerTypography.labelSm(
                                            color: highlightPill
                                                ? CustomerColors.onPrimaryFixed
                                                : CustomerColors.textMuted,
                                            fontWeight: highlightPill
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                          ).copyWith(fontSize: 11),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: recommended ? 24 : 2),
                      child: Container(
                        width: selected ? 24 : 20,
                        height: selected ? 24 : 20,
                        decoration: BoxDecoration(
                          color: selected
                              ? CustomerColors.primaryContainer
                              : CustomerColors.surfaceContainer,
                          shape: BoxShape.circle,
                        ),
                        child: selected
                            ? const Icon(
                                Icons.check_rounded,
                                size: 15,
                                color: CustomerColors.onPrimary,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Completion modal overlay matching Stitch U06 "Account Initialized!" dialog.
class CustomerProfileSuccessModal extends StatelessWidget {
  const CustomerProfileSuccessModal({
    super.key,
    required this.fullName,
    required this.companyName,
    required this.accountType,
    required this.promoApplied,
    required this.mandatoryDigitalSignature,
    required this.onContinue,
  });

  final String fullName;
  final String companyName;
  final CustomerAccountType accountType;
  final bool promoApplied;
  final bool mandatoryDigitalSignature;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final String subtitle =
        accountType == CustomerAccountType.business &&
            companyName.trim().isNotEmpty
        ? '${fullName.trim()} • ${companyName.trim()}'
        : fullName.trim();

    return Dialog(
      backgroundColor: CustomerColors.surfacePanel,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: CustomerColors.tertiaryFixed,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.verified_rounded,
                size: 36,
                color: CustomerColors.onTertiaryFixed,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Account Initialized!',
              style: CustomerTypography.headlineMd(
                color: CustomerColors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: CustomerTypography.bodyMd(color: CustomerColors.textMuted),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: CustomerColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _SummaryRow(
                    label: 'Billing Preference',
                    value: accountType == CustomerAccountType.business
                        ? 'B2B GST Verified'
                        : 'Personal / UPI',
                    valueColor: CustomerColors.onSurface,
                  ),
                  const SizedBox(height: 6),
                  _SummaryRow(
                    label: 'First Booking Credit',
                    value: promoApplied ? '₹150.00 Active' : 'None Applied',
                    valueColor: CustomerColors.primaryContainer,
                  ),
                  const SizedBox(height: 6),
                  _SummaryRow(
                    label: 'Security Level',
                    value: mandatoryDigitalSignature
                        ? 'Strict e-PoD Sign'
                        : 'Standard OTP Pod',
                    valueColor: CustomerColors.tertiary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: onContinue,
                icon: const Icon(Icons.local_shipping_outlined, size: 18),
                label: Text(
                  'Go to Booking Map',
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomerColors.primaryContainer,
                  foregroundColor: CustomerColors.onPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: CustomerTypography.labelSm(
            color: CustomerColors.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: CustomerTypography.labelSm(
            color: valueColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
