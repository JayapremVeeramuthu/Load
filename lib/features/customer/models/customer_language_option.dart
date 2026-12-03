/// View model for a language option row on U02 - Language Selection.
class CustomerLanguageOption {
  const CustomerLanguageOption({
    required this.code,
    required this.symbol,
    required this.nativeName,
    required this.englishName,
    required this.description,
    required this.voiceLabel,
    required this.ctaLabel,
    this.isDefaultActive = false,
  });

  final String code;
  final String symbol;
  final String nativeName;
  final String englishName;
  final String description;
  final String voiceLabel;
  final String ctaLabel;
  final bool isDefaultActive;
}
