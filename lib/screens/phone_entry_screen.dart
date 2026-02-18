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
    _phoneController.text = '7744917719';
    _onPhoneChanged(_phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      child: BottomCard(
        children: [
          Text('Hello there,', style: AppTextStyles.title, textAlign: TextAlign.center),
          const SizedBox(height: AppDimensions.textGap),
          Text(
            'Sign in or create account to get started',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.contentGap),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PhoneInput(
              controller: _phoneController,
              onChanged: _onPhoneChanged,
            ),
          ),
          const SizedBox(height: AppDimensions.sectionGap),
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
