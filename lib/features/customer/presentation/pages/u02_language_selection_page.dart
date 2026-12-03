import 'package:flutter/material.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_strings.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/fixtures/customer_onboarding_fixtures.dart';
import 'package:loadlink/features/customer/models/customer_language_option.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_primary_button.dart';

/// U02 - Language Selection (Stitch ID: c414a57ea3bc4304b17e85f91a285c08).
class CustomerLanguageSelectionPage extends StatelessWidget {
  const CustomerLanguageSelectionPage({
    super.key,
    required this.controller,
    this.onContinue,
  });

  final CustomerOnboardingController controller;
  final VoidCallback? onContinue;

  void _proceed(BuildContext context) {
    if (onContinue != null) {
      onContinue!();
      return;
    }
    Navigator.of(context).pushNamed(AppRoutes.customerLogin);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final selectedLang = controller.selectedLanguage;
        return Scaffold(
          backgroundColor: CustomerColors.surface,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildTopUtilityBar(context, selectedLang),
                        const SizedBox(height: 8),
                        _buildWelcomeHero(),
                        const SizedBox(height: 16),
                        for (final lang
                            in CustomerOnboardingFixtures.languages) ...[
                          _LanguageOptionCard(
                            option: lang,
                            selected: lang.code == selectedLang.code,
                            onTap: () => controller.selectLanguage(lang.code),
                          ),
                          const SizedBox(height: 12),
                        ],
                        const SizedBox(height: 4),
                        _buildSupportNotice(),
                      ],
                    ),
                  ),
                ),
                _buildBottomCtaBar(context, selectedLang),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopUtilityBar(
    BuildContext context,
    CustomerLanguageOption selectedLang,
  ) {
    final bool playing = controller.isVoiceAssistPlaying;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Semantics(
            button: true,
            label: 'Listen to voice instructions',
            child: InkWell(
              onTap: () {
                controller.toggleVoiceAssist();
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        playing
                            ? 'Voice guidance stopped'
                            : 'Playing voice guide: ${selectedLang.voiceLabel}',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
              },
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: playing
                      ? CustomerColors.primary
                      : CustomerColors.primaryFixed,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.volume_up_rounded,
                      size: 16,
                      color: playing
                          ? CustomerColors.onPrimary
                          : CustomerColors.onPrimaryFixed,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        selectedLang.voiceLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CustomerTypography.labelSm(
                          color: playing
                              ? CustomerColors.onPrimary
                              : CustomerColors.onPrimaryFixed,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: () {
            controller.selectLanguage('en');
            _proceed(context);
          },
          style: TextButton.styleFrom(
            foregroundColor: CustomerColors.textMuted,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: const Size(48, 40),
          ),
          child: Text(
            'Skip',
            style: CustomerTypography.labelMd(color: CustomerColors.textMuted),
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeHero() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: CustomerColors.secondaryFixed,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.translate_rounded,
                        size: 13,
                        color: CustomerColors.onSecondaryFixed,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          CustomerStrings.multilingualFleet,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CustomerTypography.labelSm(
                            color: CustomerColors.onSecondaryFixed,
                          ).copyWith(fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  CustomerStrings.chooseLanguageTitle,
                  style: CustomerTypography.headlineLg(
                    color: CustomerColors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  CustomerStrings.chooseLanguageHindi,
                  style: CustomerTypography.headlineSm(
                    color: CustomerColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  CustomerStrings.chooseLanguageHint,
                  style: CustomerTypography.bodySm(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 80,
              height: 80,
              child: Image.asset(
                CustomerStrings.u02ConciergeImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportNotice() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.support_agent_rounded,
            size: 22,
            color: CustomerColors.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              CustomerStrings.dispatchSupportBanner,
              style: CustomerTypography.bodySm(color: CustomerColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCtaBar(
    BuildContext context,
    CustomerLanguageOption selectedLang,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceBright.withValues(alpha: 0.96),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: CustomerPrimaryButton(
        label: selectedLang.ctaLabel,
        onPressed: () => _proceed(context),
        backgroundColor: CustomerColors.primary,
        textStyle: CustomerTypography.headlineSm(
          color: CustomerColors.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LanguageOptionCard extends StatelessWidget {
  const _LanguageOptionCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final CustomerLanguageOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color cardBg = selected
        ? Color.lerp(
            CustomerColors.surfaceContainerLowest,
            CustomerColors.primary,
            0.04,
          )!
        : CustomerColors.surfaceContainerLowest;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      button: true,
      label: '${option.englishName} language option',
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        elevation: selected ? 3 : 1,
        shadowColor: selected
            ? CustomerColors.primary.withValues(alpha: 0.14)
            : Colors.black.withValues(alpha: 0.05),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: selected
                        ? CustomerColors.primaryFixed
                        : CustomerColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    option.symbol,
                    style: CustomerTypography.headlineSm(
                      color: CustomerColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              option.nativeName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: CustomerTypography.headlineSm(
                                color: CustomerColors.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (option.nativeName != option.englishName) ...[
                            const SizedBox(width: 8),
                            Text(
                              option.englishName,
                              style: CustomerTypography.labelSm(
                                color: CustomerColors.textMuted,
                              ),
                            ),
                          ],
                          if (selected && option.isDefaultActive) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: CustomerColors.tertiaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'Active',
                                style: CustomerTypography.labelSm(
                                  color: CustomerColors.onTertiary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        option.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CustomerTypography.bodySm(
                          color: CustomerColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: selected
                        ? CustomerColors.primary
                        : CustomerColors.surfaceContainerHigh,
                    shape: BoxShape.circle,
                  ),
                  child: selected
                      ? const Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: CustomerColors.onPrimary,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
