import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D35 — Wallet & Bank Withdrawal.
class D35WalletBankWithdrawalScreen extends StatelessWidget {
  const D35WalletBankWithdrawalScreen({
    super.key,
    required this.controller,
    required this.onBack,
    required this.onHelpTap,
    required this.onProfileTap,
    required this.onTripDetailTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onBack;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;
  final VoidCallback onTripDetailTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final double rawAmount =
            double.tryParse(controller.selectedWithdrawalAmount) ?? 4820.0;
        final double tds = rawAmount * 0.01;
        final double net = rawAmount - tds;

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Wallet & Bank Withdrawal',
            subtitle: 'Escrow Secured Settlement',
            showSos: false,
            showHelp: true,
            onBack: onBack,
            onHelpTap: onHelpTap,
            onProfileTap: onProfileTap,
          ),
          stickyBottomBar: Container(
            decoration: const BoxDecoration(
              color: DriverColors.surfaceContainerLowest,
              border: Border(top: BorderSide(color: DriverColors.borderSubtle)),
            ),
            padding: const EdgeInsets.fromLTRB(
              DriverSpacing.s4,
              DriverSpacing.s3,
              DriverSpacing.s4,
              DriverSpacing.s4,
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  DriverActionButton(
                    label:
                        'TRANSFER ₹${net.toStringAsFixed(2)} ${controller.settlementRail.contains('IMPS') ? 'INSTANTLY' : 'VIA BATCH'}',
                    onPressed: controller.triggerWithdrawal,
                    backgroundColor: DriverColors.primaryContainer,
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    'NPCI Unified Payment Interface · 256-bit Bank Grade Security',
                    style: DriverTypography.labelSm(),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (controller.payoutInitiated) ...<Widget>[
                  DriverSurfaceCard(
                    color: DriverColors.emeraldSoft,
                    borderColor: DriverColors.emerald.withValues(alpha: 0.5),
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.check_circle_rounded,
                          color: DriverColors.emerald,
                        ),
                        const SizedBox(width: DriverSpacing.s3),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Payout Initiated via ${controller.settlementRail}!',
                                style: DriverTypography.labelLg(
                                  color: DriverColors.emeraldText,
                                ),
                              ),
                              Text(
                                'Reference ID: IMPS9821404192',
                                style: DriverTypography.bodyMd(
                                  color: DriverColors.emeraldText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                ],
                Container(
                  padding: const EdgeInsets.all(DriverSpacing.s5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: <Color>[
                        DriverColors.primary,
                        DriverColors.primaryContainer,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(
                            label: 'Ready for Transfer',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Escrow Secured',
                            backgroundColor:
                                DriverColors.surfaceContainerLowest,
                            textColor: DriverColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Available for Instant Withdrawal',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '₹4,820.00',
                        style: DriverTypography.displayLgMobile(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Hold Balance: ₹350.00 (FASTag Auto-topup reserve)',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Specify Withdrawal Amount',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: <Widget>[
                          _PresetChip(
                            label: '₹1,000',
                            selected:
                                controller.selectedWithdrawalAmount == '1000',
                            onTap: () => controller.setWithdrawalAmount('1000'),
                          ),
                          _PresetChip(
                            label: '₹2,500',
                            selected:
                                controller.selectedWithdrawalAmount == '2500',
                            onTap: () => controller.setWithdrawalAmount('2500'),
                          ),
                          _PresetChip(
                            label: 'Full Balance (₹4,820)',
                            selected:
                                controller.selectedWithdrawalAmount == '4820',
                            onTap: () => controller.setWithdrawalAmount('4820'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Settlement Routing',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      _RailOption(
                        title: 'Instant IMPS / UPI',
                        badge: '60 Seconds',
                        subtitle:
                            'Direct push to verified settlement node. Zero transfer fee.',
                        selected:
                            controller.settlementRail == 'Instant IMPS / UPI',
                        onTap: () =>
                            controller.setSettlementRail('Instant IMPS / UPI'),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      _RailOption(
                        title: 'Daily 08:00 PM Batch',
                        badge: 'Free',
                        subtitle:
                            'Automated end-of-shift clearing to primary linked bank.',
                        selected:
                            controller.settlementRail == 'Daily 08:00 PM Batch',
                        onTap: () => controller.setSettlementRail(
                          'Daily 08:00 PM Batch',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: DriverColors.primaryFixed,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.account_balance_rounded,
                          color: DriverColors.primary,
                        ),
                      ),
                      const SizedBox(width: DriverSpacing.s3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'HDFC Bank Ltd • Current',
                              style: DriverTypography.labelLg(),
                            ),
                            Text(
                              'A/C: •••• •••• 9104 • IFSC: HDFC0001224 · Koramangala Br.',
                              style: DriverTypography.bodyMd(),
                            ),
                          ],
                        ),
                      ),
                      const DriverTagChip(
                        label: 'Verified',
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Transfer Summary & Regulatory Deductions',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      _SummaryRow(
                        'Gross Transfer Amount',
                        '₹${rawAmount.toStringAsFixed(2)}',
                      ),
                      const _SummaryRow(
                        'Platform Processing Fee (Waived)',
                        '₹0.00',
                      ),
                      _SummaryRow(
                        'TDS (Sec 194C / Transporter 1%)',
                        '-₹${tds.toStringAsFixed(2)}',
                      ),
                      const Divider(height: DriverSpacing.s4),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Net Transfer to Bank',
                              style: DriverTypography.labelLg(),
                            ),
                          ),
                          Text(
                            '₹${net.toStringAsFixed(2)}',
                            style: DriverTypography.headlineSm(
                              color: DriverColors.emeraldText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  onTap: onTripDetailTap,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Recent Wallet Activity',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      const _ActivityTile(
                        title: 'Trip #WB-9042-KA Credit',
                        sub: 'Peenya to Whitefield Express • Today, 11:42 AM',
                        amount: '+₹1,350.00',
                        positive: true,
                      ),
                      const Divider(height: DriverSpacing.s3),
                      const _ActivityTile(
                        title: 'Bank Transfer to HDFC ••9104',
                        sub: 'Instant IMPS Settled • Yesterday, 08:00 PM',
                        amount: '-₹3,400.00',
                        positive: false,
                      ),
                      const Divider(height: DriverSpacing.s3),
                      const _ActivityTile(
                        title: 'Trip #KA-7819-BLR Credit',
                        sub: 'Fleet Hub Auto-dispatch • Yesterday, 02:15 PM',
                        amount: '+₹920.00',
                        positive: true,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: DriverColors.primary,
      labelStyle: DriverTypography.labelMd(
        color: selected ? Colors.white : DriverColors.onSurface,
      ),
    );
  }
}

class _RailOption extends StatelessWidget {
  const _RailOption({
    required this.title,
    required this.badge,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String badge;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(DriverSpacing.s3),
        decoration: BoxDecoration(
          color: selected
              ? DriverColors.primaryFixed.withValues(alpha: 0.45)
              : DriverColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? DriverColors.primary : DriverColors.borderSubtle,
          ),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? DriverColors.primary : DriverColors.outline,
            ),
            const SizedBox(width: DriverSpacing.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(title, style: DriverTypography.labelLg()),
                      ),
                      DriverTagChip(
                        label: badge,
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: DriverTypography.bodyMd()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(label, style: DriverTypography.bodyMd())),
          Text(value, style: DriverTypography.labelLg()),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.title,
    required this.sub,
    required this.amount,
    required this.positive,
  });

  final String title;
  final String sub;
  final String amount;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(
          positive ? Icons.south_west_rounded : Icons.north_east_rounded,
          color: positive
              ? DriverColors.emerald
              : DriverColors.onSurfaceVariant,
          size: 18,
        ),
        const SizedBox(width: DriverSpacing.s2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: DriverTypography.labelLg()),
              Text(sub, style: DriverTypography.bodyMd()),
            ],
          ),
        ),
        Text(
          amount,
          style: DriverTypography.labelLg(
            color: positive ? DriverColors.emeraldText : DriverColors.onSurface,
          ),
        ),
      ],
    );
  }
}
