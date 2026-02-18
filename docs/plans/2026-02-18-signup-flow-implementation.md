# Ourora Sign-Up Flow Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Build a Flutter Android app implementing the 9-screen Ourora phone sign-up flow as a UI-only prototype with Provider state management.

**Architecture:** 3 logical screens (PhoneEntry, OtpVerification, PostAuth) driven by a SignUpProvider ChangeNotifier. Each screen manages its own sub-states internally. Shared widgets (background, bottom card, buttons) extracted for reuse. Figma-exported assets used for background image and ourora logo.

**Tech Stack:** Flutter 3.x, Dart, Provider, google_fonts (for Lato), flutter_svg (for ourora logo SVG)

---

## Task 0: Environment Setup & Flutter Project Scaffold

**Files:**
- Create: `ourora-flutter/` Flutter project (via `flutter create`)
- Modify: `pubspec.yaml` (add dependencies, asset declarations)
- Create: `assets/images/background.png` (copy from Figma export)
- Create: `assets/svg/ourora_logo.svg` (copy from Figma export)

**Step 1: Install Flutter (if not already installed)**

```bash
brew install --cask flutter
flutter doctor
```

Expected: Flutter installed, Android toolchain available. Resolve any issues `flutter doctor` reports.

**Step 2: Create Flutter project**

```bash
cd /Users/prasshannas
flutter create --org com.ourora --project-name ourora_signup ourora-flutter
```

Note: This will fail if the directory already exists with non-Flutter contents. If so:
```bash
cd /Users/prasshannas/ourora-flutter
flutter create --org com.ourora --project-name ourora_signup .
```

**Step 3: Copy Figma assets into project**

```bash
mkdir -p /Users/prasshannas/ourora-flutter/assets/images
mkdir -p /Users/prasshannas/ourora-flutter/assets/svg
cp /Users/prasshannas/ourora-flutter/assets/figma/d0744519ef017e61a15c6d1f3d0e80bbb21dfaf5.png /Users/prasshannas/ourora-flutter/assets/images/background.png
cp /Users/prasshannas/ourora-flutter/assets/figma/fd356cb120fe39b047848318279d0ed0b01e424d.svg /Users/prasshannas/ourora-flutter/assets/svg/ourora_logo.svg
```

**Step 4: Update pubspec.yaml**

Replace the `dependencies` and `flutter` sections:

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  google_fonts: ^6.2.1
  flutter_svg: ^2.0.10+1

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/svg/
```

**Step 5: Install dependencies**

```bash
cd /Users/prasshannas/ourora-flutter
flutter pub get
```

Expected: All dependencies resolve successfully.

**Step 6: Verify project builds**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -20
```

Expected: BUILD SUCCESSFUL

**Step 7: Commit**

```bash
cd /Users/prasshannas/ourora-flutter
git init
git add .
git commit -m "feat: scaffold Flutter project with dependencies and assets"
```

---

## Task 1: Theme & Design Tokens

**Files:**
- Create: `lib/theme/app_theme.dart`
- Modify: `lib/main.dart`

**Step 1: Create app_theme.dart**

All Figma design tokens in one place. Every color, text style, and dimension used across the app.

```dart
// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF121212);
  static const primaryPink = Color(0xFF611547);
  static const titlePink = Color(0xFFFECAED);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const errorRed = Color(0xFFF04838);
  static const disabledGrey = Color(0xFFBFBFBF);
  static const inputPrefix = Color(0xFFF2F2F2);
  static const inputBorder = Color(0xFFF2F2F2);
  static const inputBorderFocused = Color(0xFF121212);
  static const grey100 = Color(0xFF333333);
  static const grey50 = Color(0xFFBFBFBF);
  static const barrierOverlay = Color.fromRGBO(97, 21, 71, 0.12);
  static const darkOverlay = Color.fromRGBO(0, 0, 0, 0.2);
  static const shadowMedium = Color.fromRGBO(0, 0, 0, 0.12);
}

class AppTextStyles {
  static TextStyle title = GoogleFonts.lato(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.titlePink,
  );

  static TextStyle body = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static TextStyle bodyError = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.errorRed,
  );

  static TextStyle bodyDisabled = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.disabledGrey,
  );

  static TextStyle input = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
    height: 16 / 14,
  );

  static TextStyle inputPlaceholder = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF595959),
    height: 16 / 14,
  );

  static TextStyle buttonText = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    height: 16 / 14,
  );

  static TextStyle buttonTextDark = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.background,
    height: 16 / 14,
  );
}

class AppDimensions {
  static const double buttonHeight = 40;
  static const double buttonRadius = 8;
  static const double inputHeight = 32;
  static const double inputRadius = 8;
  static const double cardRadius = 16;
  static const double otpBoxSize = 40;
  static const double otpBoxGap = 12;
  static const double cardPaddingH = 16;
  static const double cardPaddingTop = 24;
  static const double cardPaddingBottom = 48;
  static const double contentGap = 32;
  static const double sectionGap = 16;
  static const double textGap = 8;
}
```

**Step 2: Update main.dart with theme**

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/sign_up_provider.dart';
import 'screens/phone_entry_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const OuroraApp());
}

class OuroraApp extends StatelessWidget {
  const OuroraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignUpProvider(),
      child: MaterialApp(
        title: 'Ourora',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primaryPink,
            surface: AppColors.background,
          ),
        ),
        home: const PhoneEntryScreen(),
      ),
    );
  }
}
```

**Step 3: Create placeholder provider (so main.dart compiles)**

```dart
// lib/providers/sign_up_provider.dart
import 'package:flutter/foundation.dart';

enum SignUpState { phoneEntry, otpVerification, postAuth }

class SignUpProvider extends ChangeNotifier {
  String _phoneNumber = '';
  SignUpState _state = SignUpState.phoneEntry;

  String get phoneNumber => _phoneNumber;
  SignUpState get state => _state;

  void setPhoneNumber(String number) {
    _phoneNumber = number;
    notifyListeners();
  }

  void goToOtp() {
    _state = SignUpState.otpVerification;
    notifyListeners();
  }

  void goToPostAuth() {
    _state = SignUpState.postAuth;
    notifyListeners();
  }

  void reset() {
    _phoneNumber = '';
    _state = SignUpState.phoneEntry;
    notifyListeners();
  }
}
```

**Step 4: Create placeholder PhoneEntryScreen (so main.dart compiles)**

```dart
// lib/screens/phone_entry_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PhoneEntryScreen extends StatelessWidget {
  const PhoneEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Phone Entry — placeholder', style: TextStyle(color: AppColors.white)),
      ),
    );
  }
}
```

**Step 5: Verify it compiles**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 6: Commit**

```bash
git add lib/theme/app_theme.dart lib/main.dart lib/providers/sign_up_provider.dart lib/screens/phone_entry_screen.dart
git commit -m "feat: add design tokens, theme, provider skeleton, and app entry point"
```

---

## Task 2: Shared Widgets (BackgroundScaffold, BottomCard, PrimaryButton)

**Files:**
- Create: `lib/widgets/background_scaffold.dart`
- Create: `lib/widgets/bottom_card.dart`
- Create: `lib/widgets/primary_button.dart`

**Step 1: Create BackgroundScaffold**

Wraps every screen with: background image → dark overlay → barrier tint → content.

```dart
// lib/widgets/background_scaffold.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BackgroundScaffold extends StatelessWidget {
  final Widget child;
  final Widget? overlay;

  const BackgroundScaffold({
    super.key,
    required this.child,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.cover,
          ),
          // Dark overlay
          Container(color: AppColors.darkOverlay),
          // Barrier tint
          Container(color: AppColors.barrierOverlay),
          // Content
          child,
          // Optional overlay (e.g. splash logo)
          if (overlay != null) overlay!,
        ],
      ),
    );
  }
}
```

**Step 2: Create BottomCard**

The dark bottom-sheet-style card that slides up from the bottom.

```dart
// lib/widgets/bottom_card.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BottomCard extends StatelessWidget {
  final List<Widget> children;

  const BottomCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppDimensions.cardRadius),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowMedium,
              blurRadius: 48,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.cardPaddingH,
            AppDimensions.cardPaddingTop,
            AppDimensions.cardPaddingH,
            AppDimensions.cardPaddingBottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ),
      ),
    );
  }
}
```

**Step 3: Create PrimaryButton**

Supports 3 variants from the designs: primary (pink bg), secondary (white bg), ghost (no bg).

```dart
// lib/widgets/primary_button.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ButtonVariant { primary, secondary, ghost }

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final IconData? icon;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null;

    Color bgColor;
    Color textColor;
    Color iconColor;

    switch (variant) {
      case ButtonVariant.primary:
        bgColor = AppColors.primaryPink;
        textColor = AppColors.white;
        iconColor = AppColors.white;
      case ButtonVariant.secondary:
        bgColor = AppColors.white;
        textColor = AppColors.background;
        iconColor = AppColors.background;
      case ButtonVariant.ghost:
        bgColor = Colors.transparent;
        textColor = isDisabled ? AppColors.disabledGrey : AppColors.white;
        iconColor = isDisabled ? AppColors.disabledGrey : AppColors.white;
    }

    return SizedBox(
      width: variant == ButtonVariant.ghost ? null : double.infinity,
      height: AppDimensions.buttonHeight,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        child: Row(
          mainAxisSize: variant == ButtonVariant.ghost
              ? MainAxisSize.min
              : MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null || isLoading) ...[
              if (isLoading)
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: iconColor,
                  ),
                )
              else
                Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: AppTextStyles.buttonText.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Step 4: Verify it compiles**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 5: Commit**

```bash
git add lib/widgets/
git commit -m "feat: add shared widgets — BackgroundScaffold, BottomCard, PrimaryButton"
```

---

## Task 3: PhoneInput Widget & PhoneEntryScreen

**Files:**
- Create: `lib/widgets/phone_input.dart`
- Modify: `lib/screens/phone_entry_screen.dart`

**Step 1: Create PhoneInput widget**

Matches Figma: grey prefix with "+91" and chevron, white input field, 32px height, 8px radius.

```dart
// lib/widgets/phone_input.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class PhoneInput extends StatelessWidget {
  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String>? onChanged;

  const PhoneInput({
    super.key,
    required this.controller,
    this.countryCode = '+91',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.inputHeight,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        border: Border.all(color: AppColors.inputBorderFocused),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          // Country code prefix
          Container(
            color: AppColors.inputPrefix,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(countryCode, style: AppTextStyles.input),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.grey100),
              ],
            ),
          ),
          // Phone number field
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              style: AppTextStyles.input,
              decoration: InputDecoration(
                hintText: 'Phone Number',
                hintStyle: AppTextStyles.inputPlaceholder,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                isDense: true,
              ),
              onChanged: onChanged,
            ),
          ),
          // Trailing chevron
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.chevron_right, size: 16, color: AppColors.grey100),
          ),
        ],
      ),
    );
  }
}
```

**Step 2: Implement PhoneEntryScreen**

Covers Figma screens 1 (empty) and 2 (filled). Button changes from "Continue with Google" to "Verify with OTP" when phone has 10 digits.

```dart
// lib/screens/phone_entry_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/sign_up_provider.dart';
import '../widgets/background_scaffold.dart';
import '../widgets/bottom_card.dart';
import '../widgets/phone_input.dart';
import '../widgets/primary_button.dart';
import 'otp_verification_screen.dart';

class PhoneEntryScreen extends StatefulWidget {
  const PhoneEntryScreen({super.key});

  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  final _phoneController = TextEditingController();
  bool _hasValidPhone = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onPhoneChanged(String value) {
    setState(() {
      _hasValidPhone = value.length == 10;
    });
  }

  void _onVerifyWithOtp() {
    final provider = context.read<SignUpProvider>();
    provider.setPhoneNumber(_phoneController.text);
    provider.goToOtp();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OtpVerificationScreen()),
    );
  }

  void _onContinueWithGoogle() {
    // Mock: treat as if phone was entered
    _phoneController.text = '7744917719';
    _onPhoneChanged(_phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      child: BottomCard(
        children: [
          // Title section
          Text('Hello there,', style: AppTextStyles.title, textAlign: TextAlign.center),
          const SizedBox(height: AppDimensions.textGap),
          Text(
            'Sign in or create account to get started',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.contentGap),
          // Phone input
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PhoneInput(
              controller: _phoneController,
              onChanged: _onPhoneChanged,
            ),
          ),
          const SizedBox(height: AppDimensions.sectionGap),
          // Action button — changes based on phone input state
          if (_hasValidPhone)
            PrimaryButton(
              text: 'Verify with OTP',
              icon: Icons.dialpad,
              onPressed: _onVerifyWithOtp,
            )
          else
            PrimaryButton(
              text: 'Continue with Google',
              icon: Icons.g_mobiledata,
              onPressed: _onContinueWithGoogle,
            ),
        ],
      ),
    );
  }
}
```

**Step 3: Verify it compiles**

Create a stub for OtpVerificationScreen so PhoneEntryScreen compiles:

```dart
// lib/screens/otp_verification_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('OTP Screen — placeholder', style: TextStyle(color: AppColors.white)),
      ),
    );
  }
}
```

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 4: Commit**

```bash
git add lib/widgets/phone_input.dart lib/screens/phone_entry_screen.dart lib/screens/otp_verification_screen.dart
git commit -m "feat: implement PhoneEntryScreen with phone input and dynamic button"
```

---

## Task 4: OtpBoxes Widget

**Files:**
- Create: `lib/widgets/otp_boxes.dart`

**Step 1: Create OtpBoxes widget**

6 individual boxes (40x40, white, rounded 8px, 12px gap). Accepts a list of digit strings. Empty boxes show nothing, filled boxes show the digit.

```dart
// lib/widgets/otp_boxes.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OtpBoxes extends StatelessWidget {
  final List<String> digits;
  final int digitCount;

  const OtpBoxes({
    super.key,
    required this.digits,
    this.digitCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(digitCount, (index) {
        final hasDigit = index < digits.length && digits[index].isNotEmpty;
        return Container(
          width: AppDimensions.otpBoxSize,
          height: AppDimensions.otpBoxSize,
          margin: EdgeInsets.only(
            right: index < digitCount - 1 ? AppDimensions.otpBoxGap : 0,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
            border: Border.all(color: AppColors.inputBorderFocused),
          ),
          alignment: Alignment.center,
          child: hasDigit
              ? Text(digits[index], style: AppTextStyles.input)
              : null,
        );
      }),
    );
  }
}
```

**Step 2: Verify it compiles**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 3: Commit**

```bash
git add lib/widgets/otp_boxes.dart
git commit -m "feat: add OtpBoxes widget with digit display"
```

---

## Task 5: OtpVerificationScreen (All 5 Sub-states)

**Files:**
- Modify: `lib/screens/otp_verification_screen.dart`

**Step 1: Implement the full OtpVerificationScreen**

This screen handles 5 Figma states via an internal `_OtpState` enum:
- `autoFetching` (screen 3): empty boxes, spinner, "Auto Fetching OTP"
- `filled` (screen 4): filled boxes, spinner, "Verifying OTP"
- `error` (screen 5): empty boxes, red error, "Submit" button
- `errorVerifying` (screen 6): empty boxes, red error, spinner "Verifying OTP"
- `verified` (screen 7): filled boxes, white "OTP Verified, Continuing in 5.."

Mock flow: autoFetching (2s) → filled (1.5s) → verified (5s countdown) → navigate to PostAuth.
On manual submit with wrong OTP → error state. On retry → errorVerifying → verified.

```dart
// lib/screens/otp_verification_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/sign_up_provider.dart';
import '../widgets/background_scaffold.dart';
import '../widgets/bottom_card.dart';
import '../widgets/otp_boxes.dart';
import '../widgets/primary_button.dart';
import 'post_auth_screen.dart';

enum _OtpState { autoFetching, filled, error, errorVerifying, verified }

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  _OtpState _state = _OtpState.autoFetching;
  List<String> _digits = List.filled(6, '');
  int _countdown = 5;
  int _resendTimer = 36;
  Timer? _timer;
  Timer? _resendCountdown;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    _simulateAutoFetch();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _resendCountdown?.cancel();
    super.dispose();
  }

  void _startResendTimer() {
    _resendCountdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        timer.cancel();
      }
    });
  }

  void _simulateAutoFetch() {
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _digits = ['1', '2', '3', '4', '5', '6'];
        _state = _OtpState.filled;
      });
      _simulateVerify();
    });
  }

  void _simulateVerify() {
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() => _state = _OtpState.verified);
      _startCountdown();
    });
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _countdown--);
      if (_countdown <= 0) {
        timer.cancel();
        _navigateToPostAuth();
      }
    });
  }

  void _navigateToPostAuth() {
    context.read<SignUpProvider>().goToPostAuth();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PostAuthScreen()),
    );
  }

  void _onSubmit() {
    // Mock: first manual submit always fails, second succeeds
    if (_state == _OtpState.error) {
      setState(() {
        _state = _OtpState.errorVerifying;
        _digits = ['1', '2', '3', '4', '5', '6'];
      });
      _simulateVerify();
    } else {
      setState(() {
        _state = _OtpState.error;
        _digits = List.filled(6, '');
      });
    }
  }

  void _onChangeNumber() {
    _timer?.cancel();
    _resendCountdown?.cancel();
    context.read<SignUpProvider>().reset();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final phone = context.read<SignUpProvider>().phoneNumber;
    final bool hasError = _state == _OtpState.error || _state == _OtpState.errorVerifying;
    final bool isVerified = _state == _OtpState.verified;
    final bool isLoading = _state == _OtpState.autoFetching ||
        _state == _OtpState.filled ||
        _state == _OtpState.errorVerifying;

    String title;
    if (isVerified) {
      title = 'OTP Verified';
    } else {
      title = 'Verify OTP';
    }

    String buttonText;
    if (_state == _OtpState.autoFetching) {
      buttonText = 'Auto Fetching OTP';
    } else if (_state == _OtpState.filled || _state == _OtpState.errorVerifying) {
      buttonText = 'Verifying OTP';
    } else if (_state == _OtpState.verified) {
      buttonText = 'OTP Verified, Continuing in $_countdown..';
    } else {
      buttonText = 'Submit';
    }

    return BackgroundScaffold(
      child: BottomCard(
        children: [
          // Title
          Text(title, style: AppTextStyles.title, textAlign: TextAlign.center),
          if (hasError) ...[
            const SizedBox(height: AppDimensions.sectionGap),
            Text(
              'Incorrect OTP, Please try again.',
              style: AppTextStyles.bodyError,
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: AppDimensions.sectionGap),
          Text(
            'Enter the OTP sent to +91-$phone',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.contentGap),
          // OTP boxes
          OtpBoxes(digits: _digits),
          const SizedBox(height: AppDimensions.sectionGap),
          // Resend / Change number row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PrimaryButton(
                text: _resendTimer > 0
                    ? 'Resend OTP in 00:${_resendTimer.toString().padLeft(2, '0')}'
                    : 'Resend OTP',
                variant: ButtonVariant.ghost,
                onPressed: _resendTimer <= 0 ? () {} : null,
              ),
              Container(
                width: 1,
                height: 16,
                color: AppColors.grey50,
                margin: const EdgeInsets.symmetric(horizontal: 4),
              ),
              PrimaryButton(
                text: 'Change Number',
                variant: ButtonVariant.ghost,
                onPressed: _onChangeNumber,
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.sectionGap),
          // Action button
          if (isVerified)
            PrimaryButton(
              text: buttonText,
              variant: ButtonVariant.secondary,
              icon: Icons.check,
              onPressed: null,
            )
          else if (_state == _OtpState.error)
            PrimaryButton(
              text: buttonText,
              onPressed: _onSubmit,
            )
          else
            PrimaryButton(
              text: buttonText,
              isLoading: isLoading,
              onPressed: null,
            ),
        ],
      ),
    );
  }
}
```

**Step 2: Create stub PostAuthScreen**

```dart
// lib/screens/post_auth_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PostAuthScreen extends StatelessWidget {
  const PostAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Post Auth — placeholder', style: TextStyle(color: AppColors.white)),
      ),
    );
  }
}
```

**Step 3: Verify it compiles**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 4: Commit**

```bash
git add lib/screens/otp_verification_screen.dart lib/screens/post_auth_screen.dart
git commit -m "feat: implement OtpVerificationScreen with 5 sub-states and mock flow"
```

---

## Task 6: PostAuthScreen (Splash + Welcome)

**Files:**
- Modify: `lib/screens/post_auth_screen.dart`

**Step 1: Implement PostAuthScreen**

Covers Figma screens 8 (splash with ourora logo + "Setting up..") and 9 (welcome + Google/Pair buttons). Starts with blurred overlay showing logo, after 2s reveals the welcome card.

```dart
// lib/screens/post_auth_screen.dart
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/sign_up_provider.dart';
import '../widgets/background_scaffold.dart';
import '../widgets/bottom_card.dart';
import '../widgets/primary_button.dart';

class PostAuthScreen extends StatefulWidget {
  const PostAuthScreen({super.key});

  @override
  State<PostAuthScreen> createState() => _PostAuthScreenState();
}

class _PostAuthScreenState extends State<PostAuthScreen> {
  bool _showingSplash = true;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showingSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final phone = context.read<SignUpProvider>().phoneNumber;

    return BackgroundScaffold(
      overlay: _showingSplash ? _buildSplashOverlay() : null,
      child: BottomCard(
        children: [
          // Title
          Text(
            'Hi $phone,',
            style: AppTextStyles.title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.textGap),
          Text(
            'Would you like to connect your Google Profile?',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.contentGap),
          // Connect with Google (white button)
          PrimaryButton(
            text: 'Connect with Google',
            icon: Icons.g_mobiledata,
            variant: ButtonVariant.secondary,
            onPressed: () {
              // Mock — no-op for prototype
            },
          ),
          const SizedBox(height: AppDimensions.sectionGap),
          // Pair with partner (pink button)
          PrimaryButton(
            text: 'Pair with your partner',
            icon: Icons.link,
            onPressed: () {
              // Mock — no-op for prototype
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSplashOverlay() {
    return Positioned.fill(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            color: const Color.fromRGBO(0, 0, 0, 0.2),
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(0, 0, 0, 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 48,
                      child: SvgPicture.asset(
                        'assets/svg/ourora_logo.svg',
                        height: 34,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Setting up..',
                      style: AppTextStyles.body,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

**Step 2: Verify it compiles**

```bash
cd /Users/prasshannas/ourora-flutter
flutter build apk --debug 2>&1 | tail -5
```

Expected: BUILD SUCCESSFUL

**Step 3: Commit**

```bash
git add lib/screens/post_auth_screen.dart
git commit -m "feat: implement PostAuthScreen with splash overlay and welcome card"
```

---

## Task 7: Final Polish & Full Flow Test

**Files:**
- Possibly modify: any file with minor tweaks

**Step 1: Run the full app on an emulator or device**

```bash
cd /Users/prasshannas/ourora-flutter
flutter run
```

Verify the complete flow:
1. App opens on PhoneEntryScreen with "Hello there," and empty phone input
2. Type a 10-digit number → button changes to "Verify with OTP"
3. Tap "Verify with OTP" → OTP screen shows with auto-fetching spinner
4. After 2s, digits fill in → "Verifying OTP" spinner
5. After 1.5s → "OTP Verified" with countdown
6. After 5s → PostAuth splash with blurred "ourora" logo
7. After 2s → Welcome screen with Google + Pair buttons

**Step 2: Fix any visual issues**

Compare against Figma screenshot. Common issues to check:
- Font sizes and weights matching
- Color accuracy (especially the pink gradient on the ourora logo)
- Spacing between elements
- Card not scrollable if content overflows on smaller screens (add SingleChildScrollView if needed)
- Background image covering the full screen

**Step 3: Final commit**

```bash
git add -A
git commit -m "feat: complete Ourora sign-up flow — all 9 Figma screens implemented"
```

---

## Summary

| Task | What | Files | Est. |
|------|------|-------|------|
| 0 | Flutter project setup | pubspec.yaml, assets | 5 min |
| 1 | Theme + design tokens | app_theme.dart, main.dart, provider | 3 min |
| 2 | Shared widgets | background_scaffold, bottom_card, primary_button | 4 min |
| 3 | PhoneInput + PhoneEntryScreen | phone_input.dart, phone_entry_screen.dart | 4 min |
| 4 | OtpBoxes widget | otp_boxes.dart | 2 min |
| 5 | OtpVerificationScreen | otp_verification_screen.dart | 5 min |
| 6 | PostAuthScreen | post_auth_screen.dart | 4 min |
| 7 | Polish + full flow test | various | 5 min |
