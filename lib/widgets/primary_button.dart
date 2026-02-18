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
