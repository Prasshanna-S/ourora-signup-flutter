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
