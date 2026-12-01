import 'package:flutter/material.dart';

import '../services/driver_auth_service.dart';
import '../theme/driver_theme.dart';
import '../widgets/driver_components.dart';

/// D02 - Language Select Screen (copied from Stitch D02 layout using
/// Executive Fleet & Logistics colors).
class D02LanguageSelectScreen extends StatefulWidget {
  const D02LanguageSelectScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.languages = DriverLanguageOption.supportedLanguages,
  });

  final DriverAuthController controller;
  final VoidCallback? onContinue;
  final List<DriverLanguageOption> languages;

  @override
  State<D02LanguageSelectScreen> createState() =>
      _D02LanguageSelectScreenState();
}

class _D02LanguageSelectScreenState extends State<D02LanguageSelectScreen> {
  Future<void> _handleContinue() async {
    final ok = await widget.controller.confirmLanguage();
    if (!mounted) return;
    if (ok) {
      widget.onContinue?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final selectedCode = widget.controller.selectedLanguageCode;
        final errorMessage = widget.controller.errorMessage;

        return DriverResponsiveScrollScaffold(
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
                              DriverSpacing.radiusXl,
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
                            style: DriverTypography.labelSm.copyWith(
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: DriverSpacing.sm),
                    Text(
                      'Choose your language',
                      style: DriverTypography.displayLgMobile,
                    ),
                    const SizedBox(height: DriverSpacing.xs),
                    Text(
                      'Select your preferred language for routes, voice alerts, and dispatch updates.',
                      style: DriverTypography.bodyMd,
                    ),
                    const SizedBox(height: DriverSpacing.lg),
                    Column(
                      children: widget.languages.map((lang) {
                        final isSelected = lang.code == selectedCode;
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: DriverSpacing.sm,
                          ),
                          child: _LanguageOptionCard(
                            language: lang,
                            isSelected: isSelected,
                            onTap: () => widget.controller.setLanguage(lang.code),
                          ),
                        );
                      }).toList(),
                    ),
                    if (errorMessage != null) ...<Widget>[
                      const SizedBox(height: DriverSpacing.sm),
                      DriverErrorBanner(
                        message: errorMessage,
                        onDismiss: widget.controller.clearError,
                      ),
                    ],
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: DriverSpacing.md),
                  child: DriverPrimaryButton(
                    label: 'Continue',
                    isLoading: widget.controller.isBusy,
                    loadingLabel: 'Saving...',
                    onPressed: _handleContinue,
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
    final glyphBg =
        isSelected ? DriverColors.primary : DriverColors.surfaceContainer;
    final glyphColor =
        isSelected ? DriverColors.onPrimary : DriverColors.onSurfaceVariant;
    final titleColor =
        isSelected ? DriverColors.onPrimary : DriverColors.onSurface;
    final subtitleColor = isSelected
        ? DriverColors.onPrimaryContainer
        : DriverColors.onSurfaceVariant;

    return Semantics(
      selected: isSelected,
      button: true,
      label: '${language.nativeName} (${language.englishName})',
      child: Material(
        color: cardColor,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
        elevation: isSelected ? 3 : 1,
        shadowColor: DriverColors.primary.withValues(
          alpha: isSelected ? 0.16 : 0.05,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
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
                        DriverSpacing.radiusLg,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        language.glyph,
                        style: DriverTypography.headlineSm.copyWith(
                          color: glyphColor,
                        ),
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
                          style: DriverTypography.headlineSm.copyWith(
                            color: titleColor,
                          ),
                        ),
                        Text(
                          language.englishName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DriverTypography.labelMd.copyWith(
                            color: subtitleColor,
                          ),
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
                          ? DriverColors.secondaryContainer
                          : DriverColors.surfaceContainerHigh,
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
