import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _ComplianceDoc {
  const _ComplianceDoc({
    required this.title,
    required this.meta,
    required this.status,
    required this.category,
    this.isCritical = false,
  });

  final String title;
  final String meta;
  final String status;
  final String category;
  final bool isCritical;
}

const List<_ComplianceDoc> _kAllDocs = <_ComplianceDoc>[
  _ComplianceDoc(
    title: 'Commercial Driving Licence',
    meta: 'HGMV / LMV-TR • Valid till May 2031 (DigiLocker)',
    status: 'Verified',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Aadhaar Card (UIDAI)',
    meta: 'Masked •••• 9821 • e-Aadhaar Biometric Matched',
    status: 'Verified OK',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Permanent Account Number (PAN)',
    meta: 'Masked ABC••••71D • Direct NSDL Registry Check',
    status: 'Verified OK',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Driver Selfie & Liveness',
    meta: 'Face-to-DL confidence 98% Match (142ms)',
    status: '98% Match',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Police Verification Certificate',
    meta: 'KA-BLR-PV-99124 • Valid till Jan 2025',
    status: 'Clear Record',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Driver Partner Agreement (V4.2)',
    meta: 'E-Signed Oct 2022 via Aadhaar OTP',
    status: 'Signed',
    category: 'Driver KYC',
  ),
  _ComplianceDoc(
    title: 'Vehicle RC Book (KA-01-AK-4829)',
    meta: 'Heavy Goods Motor Vehicle • Valid till Oct 2037',
    status: 'Active',
    category: 'Vehicle Documents',
  ),
  _ComplianceDoc(
    title: 'Commercial Transit Insurance',
    meta: 'ICICI Lombard ₹35,00,000 Cover • Expiring in 45 Days',
    status: 'Renew Soon',
    category: 'Vehicle Documents',
  ),
  _ComplianceDoc(
    title: 'Pollution (PUC) - Secondary Truck',
    meta: 'Bolero Pickup • Expiring in 4 Days (Oct 30, 2024)',
    status: 'Critical',
    category: 'Vehicle Documents',
    isCritical: true,
  ),
  _ComplianceDoc(
    title: 'Commercial Fitness Certificate',
    meta: 'RTO Tag #FC-8931 • Valid till Nov 2025',
    status: 'Active',
    category: 'Vehicle Documents',
  ),
  _ComplianceDoc(
    title: 'National/State Goods Permit',
    meta: 'No. 4410-Permit • Valid till Aug 2026',
    status: 'Active',
    category: 'Vehicle Documents',
  ),
  _ComplianceDoc(
    title: 'Commercial Road Tax Receipt',
    meta: 'Token #Q3-2024 • Valid till Dec 2024',
    status: 'Active',
    category: 'Vehicle Documents',
  ),
];

/// D45 — Documents Status.
class D45DocumentsStatusScreen extends StatelessWidget {
  const D45DocumentsStatusScreen({
    super.key,
    required this.controller,
    required this.onUploadDocument,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onUploadDocument;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final String filter = controller.docStatusFilter;
        final List<_ComplianceDoc> visible = _kAllDocs.where((
          _ComplianceDoc d,
        ) {
          if (filter == 'All Documents') return true;
          return d.category == filter;
        }).toList();

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Documents Status',
            subtitle: 'Fleet Compliance Rating • 92%',
            showHelp: true,
            onBack: onBack,
            onSosTap: onSosTap,
            onHelpTap: onHelpTap,
            onProfileTap: onProfileTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  color: DriverColors.sosSoft,
                  borderColor: DriverColors.sosCrimson.withValues(alpha: 0.35),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(
                        Icons.warning_rounded,
                        color: DriverColors.sosCrimson,
                      ),
                      const SizedBox(width: DriverSpacing.s2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Action Needed Immediately (11 of 12 Active)',
                              style: DriverTypography.labelLg(
                                color: DriverColors.sosText,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '1 document requires renewal within 4 days to prevent duty lock.',
                              style: DriverTypography.bodyMd(
                                color: DriverColors.sosText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        const <String>[
                          'All Documents',
                          'Driver KYC',
                          'Vehicle Documents',
                        ].map((String item) {
                          final bool selected = filter == item;
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: DriverSpacing.s2,
                            ),
                            child: ChoiceChip(
                              label: Text(item),
                              selected: selected,
                              onSelected: (_) => controller.setDocFilter(item),
                              selectedColor: DriverColors.primary,
                              labelStyle: DriverTypography.labelMd(
                                color: selected
                                    ? Colors.white
                                    : DriverColors.onSurface,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                ...visible.map((_ComplianceDoc doc) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: DriverSpacing.s2),
                    child: DriverSurfaceCard(
                      onTap: doc.isCritical ? onUploadDocument : null,
                      borderColor: doc.isCritical
                          ? DriverColors.sosCrimson.withValues(alpha: 0.45)
                          : DriverColors.borderSubtle,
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
                              children: <Widget>[
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Icon(
                                      doc.isCritical
                                          ? Icons.error_rounded
                                          : Icons.check_circle_rounded,
                                      color: doc.isCritical
                                          ? DriverColors.sosCrimson
                                          : DriverColors.emerald,
                                    ),
                                    const SizedBox(width: DriverSpacing.s2),
                                    Flexible(
                                      child: Text(
                                        doc.title,
                                        style: DriverTypography.labelLg(),
                                      ),
                                    ),
                                  ],
                                ),
                                DriverTagChip(
                                  label: doc.status,
                                  backgroundColor: doc.isCritical
                                      ? DriverColors.sosSoft
                                      : DriverColors.emeraldSoft,
                                  textColor: doc.isCritical
                                      ? DriverColors.sosText
                                      : DriverColors.emeraldText,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(doc.meta, style: DriverTypography.bodyMd()),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: DriverSpacing.s3),
                DriverActionButton(
                  label: 'Upload Any Missing Document',
                  onPressed: onUploadDocument,
                  backgroundColor: DriverColors.primaryContainer,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
