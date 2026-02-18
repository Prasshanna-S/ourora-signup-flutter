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
