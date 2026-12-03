import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D06 - Choose Role Screen (Stitch ID: c536597a30da491bbf77c85522084556).
class D06ChooseRoleScreen extends StatefulWidget {
  const D06ChooseRoleScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  @override
  State<D06ChooseRoleScreen> createState() => _D06ChooseRoleScreenState();
}

class _D06ChooseRoleScreenState extends State<D06ChooseRoleScreen> {
  late final TextEditingController _inviteController;

  @override
  void initState() {
    super.initState();
    _inviteController = TextEditingController(
      text: widget.controller.inviteCode,
    );
  }

  @override
  void dispose() {
    _inviteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final selected = widget.controller.selectedRole;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Personal Profile Setup',
                  onBack: widget.onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverStatusPill(
                    label: 'Step 1 of 3 • Account Type',
                    dotColor: DriverColors.primary,
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                    showShadow: false,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Choose your role',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: DriverSpacing.lg),

                _RoleCard(
                  icon: Icons.local_shipping_outlined,
                  title: 'Owner-Driver',
                  badgeLabel: 'Popular',
                  subtitle: 'Independent Operator',
                  selected: selected == 'Owner-Driver',
                  onTap: () => widget.controller.setRole('Owner-Driver'),
                ),
                const SizedBox(height: 12),

                _RoleCard(
                  icon: Icons.domain_outlined,
                  title: 'Fleet Owner',
                  badgeLabel: 'Enterprise',
                  subtitle: 'Transport Company / Multiple Units',
                  selected: selected == 'Fleet Owner',
                  onTap: () => widget.controller.setRole('Fleet Owner'),
                ),
                const SizedBox(height: 12),

                _RoleCard(
                  icon: Icons.badge_outlined,
                  title: 'Hired Driver',
                  subtitle: 'Assigned to Fleet Partner',
                  selected: selected == 'Hired Driver',
                  onTap: () => widget.controller.setRole('Hired Driver'),
                ),

                if (selected == 'Hired Driver') ...<Widget>[
                  const SizedBox(height: 12),
                  DriverSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Fleet Owner Invite Code',
                          style: DriverTypography.labelMd(
                            color: DriverColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: TextField(
                                controller: _inviteController,
                                decoration: InputDecoration(
                                  hintText: 'e.g. FLT-8821',
                                  filled: true,
                                  fillColor: DriverColors.surfaceContainerLow,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () => widget.controller
                                  .verifyInviteCode(_inviteController.text),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(88, 52),
                                backgroundColor: DriverColors.primaryContainer,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Verify Code'),
                            ),
                          ],
                        ),
                        if (widget.controller.inviteCodeVerified) ...<Widget>[
                          const SizedBox(height: 8),
                          const DriverTagChip(
                            icon: Icons.verified_rounded,
                            label: 'Verified: Titan Heavy Haulage Fleet #14',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: DriverSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: DriverColors.primaryContainer,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'You can add extra vehicles or transition to a Fleet Owner console anytime from your account settings.',
                        style: DriverTypography.labelMd(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.lg),
                DriverActionButton(
                  label: 'Continue',
                  onPressed: widget.onContinue,
                ),
                const SizedBox(height: 8),
                Text(
                  'Secured with FreightGo High-Assurance Carrier Identity',
                  textAlign: TextAlign.center,
                  style: DriverTypography.labelSm(),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    this.badgeLabel,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? badgeLabel;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      onTap: onTap,
      borderColor: selected
          ? DriverColors.primaryContainer
          : DriverColors.borderSubtle,
      borderWidth: selected ? 1.6 : 1.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: DriverColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: selected
                      ? DriverColors.primaryContainer
                      : DriverColors.onSurface,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(title, style: DriverTypography.headlineSm()),
                        if (badgeLabel != null)
                          DriverTagChip(
                            label: badgeLabel!,
                            backgroundColor: selected
                                ? DriverColors.primaryFixed
                                : DriverColors.slateContainerLow,
                            textColor: selected
                                ? DriverColors.primaryContainer
                                : DriverColors.onSurfaceVariant,
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(subtitle, style: DriverTypography.labelMd()),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: selected
                      ? DriverColors.primary
                      : DriverColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
