import 'package:flutter/material.dart';
import 'package:loadlink/core/theme/app_theme.dart';
import 'package:loadlink/features/customer/presentation/pages/login_page.dart';

/// Default shared application entry.
///
/// Teams can also launch their isolated role entrypoints directly:
/// - Customer: `flutter run -t lib/main_customer.dart`
/// - Driver:   `flutter run -t lib/main_driver.dart`
void main() {
  runApp(const LoadLinkApp());
}

class LoadLinkApp extends StatelessWidget {
  const LoadLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LoadLink',
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
