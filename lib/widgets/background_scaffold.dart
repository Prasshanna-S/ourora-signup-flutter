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
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.cover,
          ),
          Container(color: AppColors.darkOverlay),
          Container(color: AppColors.barrierOverlay),
          child,
          if (overlay != null) overlay!,
        ],
      ),
    );
  }
}
