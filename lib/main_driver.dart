import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/driver.dart';

/// Isolated Driver entrypoint so `lib/main.dart` and `lib/features/customer/`
/// stay untouched during Driver development.
/// Run with: `flutter run -t lib/main_driver.dart`
void main() {
  runApp(const DriverApp());
}
