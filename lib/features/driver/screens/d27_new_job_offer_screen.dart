import 'package:flutter/material.dart';

import '../controllers/driver_operations_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D27 - New Job Offer Incoming Screen (Stitch ID: 1edda80774794d388c2f2c487600dfa2).
class D27NewJobOfferScreen extends StatelessWidget {
  const D27NewJobOfferScreen({
    super.key,
    required this.controller,
    this.onAcceptOffer,
    this.onDeclineOffer,
    this.onTabSelected,
  });

  final DriverOperationsController controller;
  final VoidCallback? onAcceptOffer;
  final VoidCallback? onDeclineOffer;
  final ValueChanged<int>? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return DriverResponsiveScrollScaffold(
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 0,
            onTap: (i) {
              controller.setActiveTab(i);
              onTabSelected?.call(i);
            },
          ),
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverDashboardHeader(
                  isOnline: true,
                  onStatusTap: onDeclineOffer,
                ),

                // Map Hero + Audio Alert + Direct Match + Distance Card
                DriverRouteMapPreview(
                  height: 148,
                  overlayTopLeft: InkWell(
                    onTap: controller.toggleAudioAlert,
                    child: DriverTagChip(
                      icon: controller.audioAlertEnabled
                          ? Icons.volume_up_rounded
                          : Icons.volume_off_rounded,
                      label: controller.audioAlertEnabled
                          ? 'Audio Alert On'
                          : 'Muted',
                      backgroundColor: Colors.white,
                      textColor: DriverColors.onSurface,
                    ),
                  ),
                  overlayTopRight: const DriverTagChip(
                    icon: Icons.verified_rounded,
                    label: 'Direct Match',
                    backgroundColor: DriverColors.primaryContainer,
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),

                // Countdown Alert Card (exact Stitch D27.png)
                DriverSurfaceCard(
                  color: DriverColors.primaryFixed.withValues(alpha: 0.45),
                  borderColor: DriverColors.primaryFixedDim,
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: DriverColors.primaryContainer,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.5),
                        ),
                        child: const Center(
                          child: Text(
                            '20s',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Incoming Cargo Dispatch',
                              style: DriverTypography.headlineSm(),
                            ),
                            Text(
                              'Accept now before reroute to adjacent fleet unit • 2.4 km pickup • 29.2 km (1h 15m)',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Guaranteed Net Payout Card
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
                          children: <Widget>[
                            Text(
                              'GUARANTEED NET PAYOUT',
                              style: DriverTypography.labelSm(),
                            ),
                            const DriverTagChip(
                              icon: Icons.bolt_rounded,
                              label: 'Instant Credit',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Text(
                            '₹1,250',
                            style:
                                DriverTypography.displayLgMobile(
                                  color: DriverColors.primary,
                                ).copyWith(
                                  fontFeatures: DriverTypography.tabularFigures,
                                ),
                          ),
                          Text(
                            'incl. taxes',
                            style: DriverTypography.labelMd(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: controller.toggleFareBreakdown,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: DriverColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    const Icon(
                                      Icons.account_balance_wallet_outlined,
                                      size: 18,
                                      color: DriverColors.primaryContainer,
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        'Fare Composition',
                                        style: DriverTypography.labelMd(
                                          color: DriverColors.onSurface,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Flexible(
                                      child: Text(
                                        'View Breakdown',
                                        style: DriverTypography.labelMd(
                                          color: DriverColors.primaryContainer,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      controller.fareBreakdownExpanded
                                          ? Icons.expand_less_rounded
                                          : Icons.expand_more_rounded,
                                      color: DriverColors.primaryContainer,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (controller.fareBreakdownExpanded) ...<Widget>[
                        const SizedBox(height: 10),
                        const _FareLine('Standard Route Base Fare', '₹1,000'),
                        const _FareLine(
                          'Heavy Load Tier-1 Bonus (+20%)',
                          '₹200',
                        ),
                        const _FareLine(
                          'Electronic Tollway Reimbursement',
                          '₹50',
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Route Waypoints Card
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
                          children: <Widget>[
                            Text(
                              'Route Waypoints',
                              style: DriverTypography.headlineSm(),
                            ),
                            const DriverTagChip(
                              icon: Icons.pin_drop_outlined,
                              label: '2 Stations',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      const _WaypointBlock(
                        badge: 'PICKUP • 8 MINS AWAY',
                        timeLabel: 'Reporting 09:30 AM',
                        title: 'ABC Logistics Hub',
                        address:
                            'Dock Bay 4B, Sector 3, Peenya Industrial Area, Bengaluru',
                        extra: 'Consignor: Precision Aerospace Components Ltd.',
                        isPickup: true,
                      ),
                      const Divider(height: 20),
                      const _WaypointBlock(
                        badge: 'FINAL DROP-OFF',
                        timeLabel: 'Est. 10:45 AM',
                        title: 'Kalyani Tech Park, Tower Delta',
                        address:
                            'Priority Cargo Gate 2, EPIP Zone, Whitefield, Bengaluru',
                        extra: 'Receiving: Heavy Receiving Bay 1',
                        isPickup: false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Consignment & Fleet Specs
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Consignment & Fleet Specs',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              'Tata Ace (Mini Truck Match) • Unit #842',
                              style: DriverTypography.labelLg(),
                            ),
                            const DriverTagChip(
                              dotColor: DriverColors.emerald,
                              label: '100% Fit',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: const <Widget>[
                          Expanded(
                            child: _SpecBox(
                              label: 'GROSS WEIGHT',
                              value: '550 kg',
                              sub: 'Safe (Ace cap 750kg)',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _SpecBox(
                              label: 'CARGO UNITS',
                              value: '12 Crates',
                              sub: 'Strapped wooden crates',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const _SpecBox(
                        label: 'COMMODITY CATEGORY',
                        value: 'Industrial Machine Parts & Hardware',
                        sub: 'Non-Hazardous • Forklift loading + 4-Digit OTP',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverActionButton(
                  label: 'ACCEPT LOAD DISPATCH',
                  trailingIcon: Icons.double_arrow_rounded,
                  onPressed: onAcceptOffer,
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: onDeclineOffer,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    foregroundColor: DriverColors.onSurfaceVariant,
                    side: const BorderSide(color: DriverColors.borderSubtle),
                  ),
                  icon: const Icon(Icons.close_rounded),
                  label: const Text('Pass / Decline Offer'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _FareLine extends StatelessWidget {
  const _FareLine(this.label, this.amount);

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(child: Text(label, style: DriverTypography.labelMd())),
          Text(
            amount,
            style: DriverTypography.labelLg(color: DriverColors.onSurface),
          ),
        ],
      ),
    );
  }
}

class _WaypointBlock extends StatelessWidget {
  const _WaypointBlock({
    required this.badge,
    required this.timeLabel,
    required this.title,
    required this.address,
    required this.extra,
    required this.isPickup,
  });

  final String badge;
  final String timeLabel;
  final String title;
  final String address;
  final String extra;
  final bool isPickup;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            DriverTagChip(
              label: badge,
              backgroundColor: isPickup
                  ? DriverColors.primaryFixed
                  : DriverColors.amberSoft,
              textColor: isPickup
                  ? DriverColors.primary
                  : DriverColors.amberText,
            ),
            Text(timeLabel, style: DriverTypography.labelSm()),
          ],
        ),
        const SizedBox(height: 6),
        Text(title, style: DriverTypography.headlineSm()),
        Text(address, style: DriverTypography.labelMd()),
        const SizedBox(height: 4),
        Text(
          extra,
          style: DriverTypography.labelSm(color: DriverColors.primaryContainer),
        ),
      ],
    );
  }
}

class _SpecBox extends StatelessWidget {
  const _SpecBox({required this.label, required this.value, required this.sub});

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: DriverColors.slateSurface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: DriverTypography.labelSm()),
          Text(value, style: DriverTypography.headlineSm()),
          Text(sub, style: DriverTypography.labelSm()),
        ],
      ),
    );
  }
}
