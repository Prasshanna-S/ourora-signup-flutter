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
