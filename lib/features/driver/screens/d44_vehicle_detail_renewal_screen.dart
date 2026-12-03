import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D44 — Vehicle Detail & Renewal.
class D44VehicleDetailRenewalScreen extends StatefulWidget {
  const D44VehicleDetailRenewalScreen({
    super.key,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  State<D44VehicleDetailRenewalScreen> createState() =>
      _D44VehicleDetailRenewalScreenState();
}

class _D44VehicleDetailRenewalScreenState
    extends State<D44VehicleDetailRenewalScreen> {
  bool _renewalUploaded = false;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Vehicle Detail & Renewal',
        subtitle: 'KA-01-AK-4829 • Active On-Duty',
        showHelp: true,
        onBack: widget.onBack,
        onSosTap: widget.onSosTap,
        onHelpTap: widget.onHelpTap,
        onProfileTap: widget.onProfileTap,
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: const <Widget>[
                        Text(
                          'Tata Ace Gold · High Deck',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        DriverTagChip(
                          label: 'AIS-140 Certified',
                          backgroundColor: DriverColors.emeraldSoft,
                          textColor: DriverColors.emeraldText,
                          icon: Icons.verified_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    'Verified Fleet Views (4 of 4 Passed): Front, Side, Cargo Bed, Rear Reflectors',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children: const <Widget>[
                      DriverTagChip(label: 'Max 750 kg'),
                      DriverTagChip(label: '35.2 sq ft Cargo Bed'),
                      DriverTagChip(label: 'Odometer: 48,210 km'),
                      DriverTagChip(label: 'FASTag: 6014-8821-9042'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(
                  'Statutory Compliance',
                  style: DriverTypography.headlineSm(),
                ),
                DriverTagChip(
                  label: _renewalUploaded ? 'All OK' : '1 Action Req',
                  backgroundColor: _renewalUploaded
                      ? DriverColors.emeraldSoft
                      : DriverColors.amberSoft,
                  textColor: _renewalUploaded
                      ? DriverColors.emeraldText
                      : DriverColors.amberText,
                ),
              ],
            ),
            const SizedBox(height: DriverSpacing.s2),
            DriverSurfaceCard(
              child: Column(
                children: <Widget>[
                  const _ComplianceRow(
                    'Registration Certificate (RC)',
                    'Valid till Oct 2037 • KA Transport Dept',
                    true,
                  ),
                  const Divider(),
                  _ComplianceRow(
                    'Commercial Insurance',
                    _renewalUploaded
                        ? 'insurance_policy_2025.pdf submitted (2h SLA)'
                        : 'Expiring in 45 Days • Policy #ICICI-8841',
                    _renewalUploaded,
                  ),
                  const Divider(),
                  const _ComplianceRow(
                    'Fitness Certificate (FC)',
                    'Valid till Nov 2025 • Passed Inspection',
                    true,
                  ),
                  const Divider(),
                  const _ComplianceRow(
                    'Pollution Certificate (PUC)',
                    'Valid till Mar 2025 • Emission Normal',
                    true,
                  ),
                  const Divider(),
                  const _ComplianceRow(
                    'State Goods Permit',
                    'Valid till Aug 2026 • Karnataka Commercial',
                    true,
                  ),
                  const Divider(),
                  const _ComplianceRow(
                    'Commercial Road Tax',
                    'Paid & Valid till Dec 2024',
                    true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              color: DriverColors.amberSoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Upload Renewal Copy (insurance_policy_2025.pdf • 1.4 MB)',
                    style: DriverTypography.labelLg(
                      color: DriverColors.amberText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Admin SLA: Approved within 2 hours by Verification Desk.',
                    style: DriverTypography.bodyMd(
                      color: DriverColors.onSecondaryFixed,
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  DriverActionButton(
                    label: _renewalUploaded
                        ? 'Renewal Document Submitted'
                        : 'Upload Renewal Document',
                    onPressed: _renewalUploaded
                        ? null
                        : () => setState(() => _renewalUploaded = true),
                    backgroundColor: DriverColors.primaryContainer,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ComplianceRow extends StatelessWidget {
  const _ComplianceRow(this.title, this.subtitle, this.ok);

  final String title;
  final String subtitle;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          Icon(
            ok ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
            color: ok ? DriverColors.emerald : DriverColors.secondaryAmber,
            size: 20,
          ),
          const SizedBox(width: DriverSpacing.s2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: DriverTypography.labelLg()),
                Text(subtitle, style: DriverTypography.bodyMd()),
              ],
            ),
          ),
          DriverTagChip(
            label: ok ? 'OK' : 'Renew',
            backgroundColor: ok
                ? DriverColors.emeraldSoft
                : DriverColors.amberSoft,
            textColor: ok ? DriverColors.emeraldText : DriverColors.amberText,
          ),
        ],
      ),
    );
  }
}
