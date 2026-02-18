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
          PrimaryButton(
            text: 'Connect with Google',
            icon: Icons.g_mobiledata,
            variant: ButtonVariant.secondary,
            onPressed: () {},
          ),
          const SizedBox(height: AppDimensions.sectionGap),
          PrimaryButton(
            text: 'Pair with your partner',
            icon: Icons.link,
            onPressed: () {},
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
