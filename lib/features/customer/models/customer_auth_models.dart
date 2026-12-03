/// Account classification options across U04 and U06.
enum CustomerAccountType { personal, business }

/// Country dialing code option for U04 phone input.
class CustomerCountryCode {
  const CustomerCountryCode({
    required this.dialCode,
    required this.countryName,
    required this.shortCode,
  });

  final String dialCode;
  final String countryName;
  final String shortCode;
}

/// Metric item for splash (U01) and network status (U04) cards.
class CustomerMetricItem {
  const CustomerMetricItem({
    required this.value,
    this.unit = '',
    required this.label,
    this.highlightValue = false,
  });

  final String value;
  final String unit;
  final String label;
  final bool highlightValue;
}
