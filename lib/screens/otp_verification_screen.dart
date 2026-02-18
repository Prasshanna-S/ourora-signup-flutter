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
    final bool hasError =
        _state == _OtpState.error || _state == _OtpState.errorVerifying;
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
    } else if (_state == _OtpState.filled ||
        _state == _OtpState.errorVerifying) {
      buttonText = 'Verifying OTP';
    } else if (_state == _OtpState.verified) {
      buttonText = 'OTP Verified, Continuing in $_countdown..';
    } else {
      buttonText = 'Submit';
    }

    return BackgroundScaffold(
      child: BottomCard(
        children: [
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
          OtpBoxes(digits: _digits),
          const SizedBox(height: AppDimensions.sectionGap),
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
