import 'package:flutter/material.dart';

import '../controllers/driver_auth_controller.dart';
import '../fixtures/driver_auth_fixtures.dart';
import '../models/driver_auth_models.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_theme.dart';

/// D02 - Language Select Screen (Stitch ID: 2120ee4a45be41bbbe2a8493b98e2560).
class D02LanguageSelectScreen extends StatelessWidget {
  const D02LanguageSelectScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.languages = DriverAuthFixtures.languages,
  });

  final DriverAuthController controller;
  final VoidCallback? onContinue;
  final List<DriverLanguageOption> languages;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final selectedCode = controller.selectedLanguageCode;

        return DriverResponsiveScrollScaffold(
          backgroundColor: DriverColors.slateSurface,
          padding: const EdgeInsets.fromLTRB(
            DriverSpacing.md,
            DriverSpacing.md,
            DriverSpacing.md,
            DriverSpacing.lg,
          ),
          builder: (context, _) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: DriverColors.primaryFixed,
                            borderRadius: BorderRadius.circular(
                              DriverSpacing.radiusCard,
                            ),
                          ),
                          child: const Icon(
                            Icons.translate_rounded,
                            size: 22,
                            color: DriverColors.onPrimaryFixed,
                          ),
                        ),
                        const SizedBox(width: DriverSpacing.sm),
                        Expanded(
                          child: Text(
                            'DRIVER APP',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: DriverTypography.labelSm(
                              color: DriverColors.slateOnSurfaceVariant,
                            ).copyWith(letterSpacing: 0.8),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: DriverSpacing.sm),
                    Text(
                      'Choose your language',
                      style: DriverTypography.displayLgMobile(
                        color: DriverColors.slateOnSurface,
                      ),
                    ),
                    const SizedBox(height: DriverSpacing.xs),
                    Text(
                      'Select your preferred language for routes, voice alerts, and dispatch updates.',
                      style: DriverTypography.bodyMd(
                        color: DriverColors.slateOnSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: DriverSpacing.lg),
                    Column(
                      children: languages.map((lang) {
                        final isSelected = lang.code == selectedCode;
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: DriverSpacing.sm,
                          ),
                          child: _LanguageOptionCard(
                            language: lang,
                            isSelected: isSelected,
                            onTap: () => controller.setLanguage(lang.code),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: DriverSpacing.md),
                  child: DriverActionButton(
                    label: 'Continue',
                    backgroundColor: DriverColors.secondaryAmber,
                    foregroundColor: DriverColors.onSecondaryFixed,
                    onPressed: onContinue,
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

class _LanguageOptionCard extends StatelessWidget {
  const _LanguageOptionCard({
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  final DriverLanguageOption language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cardColor = isSelected
        ? DriverColors.primaryContainer
        : DriverColors.surfaceContainerLowest;
    final glyphBg = isSelected
        ? DriverColors.primary
        : DriverColors.slateContainer;
    final glyphColor = isSelected
        ? DriverColors.onPrimary
        : DriverColors.slateOnSurfaceVariant;
    final titleColor = isSelected
        ? DriverColors.onPrimary
        : DriverColors.slateOnSurface;
    final subtitleColor = isSelected
        ? DriverColors.onPrimaryContainer
        : DriverColors.slateOnSurfaceVariant;

    return Semantics(
      selected: isSelected,
      button: true,
      label: '${language.nativeName} (${language.englishName})',
      child: Material(
        color: cardColor,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
        elevation: isSelected ? 3 : 1,
        shadowColor: DriverColors.primary.withValues(
          alpha: isSelected ? 0.16 : 0.05,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DriverSpacing.md,
                vertical: DriverSpacing.sm,
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: glyphBg,
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusXl,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        language.glyph,
                        style: DriverTypography.headlineSm(color: glyphColor),
                      ),
                    ),
                  ),
                  const SizedBox(width: DriverSpacing.md),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          language.nativeName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DriverTypography.headlineSm(color: titleColor),
                        ),
                        Text(
                          language.englishName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DriverTypography.labelMd(color: subtitleColor),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: DriverSpacing.sm),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? DriverColors.secondaryAmber
                          : DriverColors.slateContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check_rounded,
                            size: 18,
                            color: DriverColors.onSecondaryFixed,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
