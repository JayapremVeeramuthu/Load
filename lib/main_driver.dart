import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/screens/driver_flow_screen.dart';

/// Isolated Driver entrypoint so `lib/main.dart` and `lib/features/customer/`
/// remain untouched during Driver development.
/// Run with: `flutter run -t lib/main_driver.dart`
void main() {
  runApp(const DriverAppScreen());
}
