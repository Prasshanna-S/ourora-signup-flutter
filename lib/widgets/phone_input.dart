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
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.chevron_right, size: 16, color: AppColors.grey100),
          ),
        ],
      ),
    );
  }
}
