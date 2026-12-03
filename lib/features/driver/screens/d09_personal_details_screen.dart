import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D09 - Personal Details Screen (Stitch ID: 4bdf98e1bb704fc78edaa8bd3845aab4).
class D09PersonalDetailsScreen extends StatefulWidget {
  const D09PersonalDetailsScreen({
    super.key,
    required this.controller,
    this.onSaveAndContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onSaveAndContinue;
  final VoidCallback? onBack;

  @override
  State<D09PersonalDetailsScreen> createState() =>
      _D09PersonalDetailsScreenState();
}

class _D09PersonalDetailsScreenState extends State<D09PersonalDetailsScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _guardianCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _pincodeCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _emergencyNameCtrl;
  late final TextEditingController _emergencyPhoneCtrl;
  late final TextEditingController _referralCtrl;

  @override
  void initState() {
    super.initState();
    final c = widget.controller;
    _nameCtrl = TextEditingController(text: c.fullName);
    _guardianCtrl = TextEditingController(text: c.guardianName);
    _addressCtrl = TextEditingController(text: c.addressLine1);
    _pincodeCtrl = TextEditingController(text: c.pincode);
    _cityCtrl = TextEditingController(text: c.cityState);
    _emergencyNameCtrl = TextEditingController(text: c.emergencyName);
    _emergencyPhoneCtrl = TextEditingController(text: c.emergencyPhone);
    _referralCtrl = TextEditingController(text: c.referralCode);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _guardianCtrl.dispose();
    _addressCtrl.dispose();
    _pincodeCtrl.dispose();
    _cityCtrl.dispose();
    _emergencyNameCtrl.dispose();
    _emergencyPhoneCtrl.dispose();
    _referralCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final c = widget.controller;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Personal Details',
                  onBack: widget.onBack,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Flexible(
                      child: DriverTagChip(
                        label: 'STEP 1 OF 8 • PERSONAL KYC',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const DriverTagChip(
                      icon: Icons.cloud_done_outlined,
                      label: 'Auto-saving',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Personal details',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Please ensure all details precisely match your official Government ID (Aadhaar / PAN card).',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Driver Portrait Card
                DriverSurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: DriverColors.primaryFixed,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.photo_camera_outlined,
                          size: 28,
                          color: DriverColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Driver Portrait Photo',
                              style: DriverTypography.headlineSm(),
                            ),
                            Text(
                              'White background preferred. Ears clearly visible.',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Basic Information Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.badge_outlined,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Basic Information',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _LabeledInput(
                        label: 'Full Name (as per Aadhaar)',
                        controller: _nameCtrl,
                        suffix: const Icon(
                          Icons.verified_rounded,
                          color: DriverColors.emerald,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _LabeledInput(
                        label: "Father's / Husband's Full Name",
                        controller: _guardianCtrl,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              'Date of Birth (DOB)',
                              style: DriverTypography.labelMd(
                                color: DriverColors.onSurface,
                              ),
                            ),
                            const DriverTagChip(
                              label: '35 Yrs (Eligible ≥ 18)',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                c.dob,
                                style: DriverTypography.bodyMd(
                                  color: DriverColors.onSurface,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.calendar_today_rounded,
                              size: 18,
                              color: DriverColors.primaryContainer,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Gender',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <String>['Male', 'Female', 'Other'].map((g) {
                          final active = c.gender == g;
                          return ChoiceChip(
                            label: Text(g),
                            selected: active,
                            selectedColor: DriverColors.primaryContainer,
                            labelStyle: DriverTypography.labelMd(
                              color: active
                                  ? Colors.white
                                  : DriverColors.onSurface,
                            ),
                            onSelected: (_) => c.setGender(g),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Residential Address Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.home_outlined,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Residential Address',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _LabeledInput(
                        label: 'Current Address Line 1',
                        controller: _addressCtrl,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            flex: 2,
                            child: _LabeledInput(
                              label: 'Pincode',
                              controller: _pincodeCtrl,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 3,
                            child: _LabeledInput(
                              label: 'City & State',
                              controller: _cityCtrl,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: c.permanentSameAsCurrent,
                        activeColor: DriverColors.primaryContainer,
                        onChanged: (v) => c.togglePermanentSame(v ?? true),
                        title: Text(
                          'Permanent address is same as current operational address',
                          style: DriverTypography.labelMd(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Emergency Contact & Experience
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.contact_phone_outlined,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Emergency Contact',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _LabeledInput(
                        label: 'Primary Emergency Contact Person',
                        controller: _emergencyNameCtrl,
                      ),
                      const SizedBox(height: 12),
                      _LabeledInput(
                        label: 'Mobile Number',
                        controller: _emergencyPhoneCtrl,
                        keyboardType: TextInputType.phone,
                        suffix: const Icon(
                          Icons.verified_user_outlined,
                          color: DriverColors.primaryContainer,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Commercial Driving Experience',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children:
                            <String>[
                              '1 - 3 Years',
                              '3 - 5 Years',
                              '5 - 8 Years',
                              '8+ Years (Executive Qualified)',
                            ].map((exp) {
                              final active = c.experienceRange == exp;
                              return ChoiceChip(
                                label: Text(exp),
                                selected: active,
                                selectedColor: DriverColors.primaryFixed,
                                labelStyle: DriverTypography.labelSm(
                                  color: active
                                      ? DriverColors.primary
                                      : DriverColors.onSurfaceVariant,
                                ),
                                onSelected: (_) => c.setExperience(exp),
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Languages Known (Select all that apply)',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children:
                            <String>[
                              'English',
                              'Hindi',
                              'Kannada',
                              'Tamil',
                              'Telugu',
                            ].map((lang) {
                              final active = c.knownLanguages.contains(lang);
                              return FilterChip(
                                label: Text(lang),
                                selected: active,
                                selectedColor: DriverColors.primaryFixed,
                                checkmarkColor: DriverColors.primary,
                                onSelected: (_) => c.toggleKnownLanguage(lang),
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 14),
                      _LabeledInput(
                        label: 'Referral Code (Optional)',
                        controller: _referralCtrl,
                        suffix: const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: DriverTagChip(
                            icon: Icons.check_circle_rounded,
                            label: 'Applied',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Icon(
                      Icons.history_edu_rounded,
                      size: 16,
                      color: DriverColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Draft auto-saved 20s ago',
                        style: DriverTypography.labelSm(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverActionButton(
                  label: 'Save & Continue',
                  onPressed: () {
                    c.fullName = _nameCtrl.text.trim();
                    c.markStepCompleted(1);
                    widget.onSaveAndContinue?.call();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _LabeledInput extends StatelessWidget {
  const _LabeledInput({
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.suffix,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: DriverTypography.labelMd(color: DriverColors.onSurface),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: DriverTypography.bodyMd(color: DriverColors.onSurface),
          decoration: InputDecoration(
            filled: true,
            fillColor: DriverColors.surfaceContainerLow,
            suffixIcon: suffix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: DriverColors.primaryContainer,
                width: 1.8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
