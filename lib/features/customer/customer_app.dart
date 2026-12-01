import 'package:flutter/material.dart';
import 'package:loadlink/core/theme/app_theme.dart';
import 'package:loadlink/features/customer/presentation/pages/login_page.dart';

/// Standalone Customer App shell for co-worker development.
/// Run independently via: `flutter run -t lib/main_customer.dart`
class CustomerApp extends StatelessWidget {
  const CustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LoadLink Customer',
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
