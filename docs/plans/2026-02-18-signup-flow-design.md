# Ourora Sign-Up Flow — Flutter Design

## Overview

Flutter Android app implementing the 9-screen phone sign-up flow from the Figma "Home(copy)" file. UI-only prototype with mock navigation and simulated OTP verification.

## Screen Mapping

The 9 Figma frames map to 3 logical screens:

| Logical Screen | Figma Frames | States |
|---|---|---|
| **PhoneEntryScreen** | 151:1647, 151:1686 | empty input, filled input |
| **OtpVerificationScreen** | 151:1752, 152:1700, 152:1753, 152:1805, 152:1858 | auto-fetching, filled/verifying, error+submit, error+verifying, verified |
| **PostAuthScreen** | 150:4316, 152:2751 | splash/setup overlay, welcome/pair |

## Design System (from Figma)

### Colors
- Background: `#121212` (grey/120)
- Primary pink: `#611547` (pink/120)
- Title text: `#FECAED` (pink/25)
- Body text: `#FFFFFF` (white)
- Error text: `#F04838` (red/75)
- Disabled text: `#BFBFBF` (grey/50)
- Input bg: `#FFFFFF`, prefix bg: `#F2F2F2`
- Barrier overlay: `rgba(97, 21, 71, 0.12)`
- Dark overlay on bg: `rgba(0, 0, 0, 0.2)`

### Typography
- Title: Lato Bold, 24px, color pink/25
- Body: Lato Regular, 14px, color white
- Input: Lato Regular, 14px
- OTP digits: Lato Regular, 14px

### Dimensions
- Screen: 412x892 (use responsive layout)
- Bottom card: full width, rounded top 16px, padding 16h/24v top, 48 bottom
- Buttons: height 40px, rounded 8px
- OTP boxes: 40x40, rounded 8px, 12px gap
- Input height: 32px, rounded 8px

## Architecture

### State Management
- Provider (ChangeNotifier) via `SignUpProvider`
- `SignUpState` enum: `phoneEntry`, `otpVerification`, `postAuth`
- Sub-states handled locally within each screen

### File Structure
```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── providers/
│   └── sign_up_provider.dart
├── screens/
│   ├── phone_entry_screen.dart
│   ├── otp_verification_screen.dart
│   └── post_auth_screen.dart
├── widgets/
│   ├── background_scaffold.dart
│   ├── bottom_card.dart
│   ├── phone_input.dart
│   ├── otp_boxes.dart
│   └── primary_button.dart
assets/
└── images/
    └── background.png
```

### Navigation Flow
1. PhoneEntryScreen: user enters phone → taps "Verify with OTP"
2. OtpVerificationScreen: auto-fetch timer → OTP fills → verify → success countdown
3. PostAuthScreen: splash overlay → welcome with Google/Pair options

### Mock Behavior
- Phone entry: any 10-digit number accepted
- OTP auto-fetch: 2-second simulated delay, then auto-fills "123456"
- OTP verification: 1.5-second spinner, then verified
- Error state: shown on first manual submit with wrong OTP, auto-corrects on retry
- Verified countdown: 5→0 seconds then navigates
- Setup splash: 2-second delay then reveals welcome
