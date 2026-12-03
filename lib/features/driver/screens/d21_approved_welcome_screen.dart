import 'package:flutter/material.dart';

import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D21 - Approved Welcome Screen (Stitch ID: 726cba75c7e6465582703fffa9692825).
class D21ApprovedWelcomeScreen extends StatelessWidget {
  const D21ApprovedWelcomeScreen({
    super.key,
    this.onGoToDashboard,
    this.onBack,
  });

  final VoidCallback? onGoToDashboard;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverOnboardingHeader(
              title: 'Partner Account Active',
              onBack: onBack,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: DriverTagChip(
                icon: Icons.verified_rounded,
                label: 'Partner Account Approved & Active',
                backgroundColor: DriverColors.emeraldSoft,
                textColor: DriverColors.emeraldText,
              ),
            ),
            const SizedBox(height: DriverSpacing.sm),
            Text(
              'Welcome aboard, Ravi!',
              style: DriverTypography.displayLgMobile(),
            ),
            const SizedBox(height: 6),
            Text(
              'You are now an official FreightGo Driver Partner. Your commercial vehicle KA 01 AK 4829 is cleared for instant load dispatch.',
              style: DriverTypography.bodyMd(),
            ),
            const SizedBox(height: DriverSpacing.md),

            // Partner ID & Vehicle Card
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Driver Partner ID',
                              style: DriverTypography.labelSm(),
                            ),
                            Text(
                              'FG-DRV-84920',
                              style: DriverTypography.headlineSm(),
                            ),
                          ],
                        ),
                      ),
                      const DriverTagChip(
                        icon: Icons.qr_code_2_rounded,
                        label: 'Scanned',
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Text(
                    'Tata Ace Gold (Mini Truck - Open Body)',
                    style: DriverTypography.labelLg(
                      color: DriverColors.onSurface,
                    ),
                  ),
                  Text(
                    'Payload Capacity: 750 kg • Peenya, Whitefield, Hosur Rd Corridors',
                    style: DriverTypography.labelMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.md),

            // Starter Bonus Banner
            DriverSurfaceCard(
              color: DriverColors.primaryContainer,
              borderColor: DriverColors.primaryContainer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: const <Widget>[
                      Icon(
                        Icons.workspace_premium_rounded,
                        color: DriverColors.secondaryAmber,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'First Week Starter Bonus',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DriverTagChip(
                        label: '0 / 5 Done',
                        backgroundColor: Colors.white,
                        textColor: DriverColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Earn extra ₹1,500 Bonus! Complete your first 5 trips across Peenya or Whitefield corridor before Sunday midnight.',
                    style: DriverTypography.labelMd(
                      color: DriverColors.primaryFixedDim,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.md),

            // Orientation & Protocol Card
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Quick Protocol Reminders',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '1. Fasten cargo tension ratchets & waterproof tarp\n'
                    '2. Inspect front/rear tyre pressure before login\n'
                    '3. Handshake mandatory OTP verification at warehouse\n'
                    '• HDFC Bank •••• 9214 (Daily automatic settlement)',
                    style: DriverTypography.labelMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.lg),

            DriverActionButton(
              label: 'Go to Driver Dashboard (Go Online)',
              onPressed: onGoToDashboard,
            ),
          ],
        );
      },
    );
  }
}
