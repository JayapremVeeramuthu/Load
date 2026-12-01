# Driver Module (`lib/features/driver/`)

- **Working Flag:** See [`workingFlag`](./workingFlag) (`workingName: Bugzx`, `workingOn: Login and Verify`).
- **Frontend Only:** Pure Flutter UI + lightweight frontend state controller (`DriverAuthController`) with pluggable `DriverAuthHooks` callbacks.
- **Isolation Rule:** All Driver files live strictly inside `lib/features/driver/` (plus `lib/main_driver.dart` and `test/driver/`). Customer pages live separately under `lib/features/customer/` (`lib/main_customer.dart`, `test/customer/`).

## Quick Run (Driver Entrypoint)

```bash
flutter run -t lib/main_driver.dart
```

## Easy Backend Connection Later

Pass async callbacks into `DriverAuthHooks` when your backend API is ready—no screen code needs to change:

```dart
DriverApp(
  hooks: DriverAuthHooks(
    onLanguageChanged: (langCode) async => const DriverActionResult.ok(),
    onSendOtp: (countryCode, phone) async => const DriverActionResult.ok(),
    onResendOtp: (countryCode, phone) async => const DriverActionResult.ok(),
    onVerifyOtp: (countryCode, phone, otp) async => const DriverActionResult.ok(),
  ),
  onAuthenticated: (controller) {
    // Navigate to next driver screen
  },
)
```

## Included Screens (Stitch Executive Fleet & Logistics Design)

1. `D01` — `D01DriverSplashScreen` (Driver Splash)
2. `D02` — `D02LanguageSelectScreen` (Language Select)
3. `D03` — `D03WalkthroughScreen` (Walkthrough)
4. `D04` — `D04PhoneNumberScreen` (Phone Number Login)
5. `D05` — `D05OtpVerifyScreen` (OTP Verify)
