import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF121212);
  static const primaryPink = Color(0xFF611547);
  static const titlePink = Color(0xFFFECAED);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const errorRed = Color(0xFFF04838);
  static const disabledGrey = Color(0xFFBFBFBF);
  static const inputPrefix = Color(0xFFF2F2F2);
  static const inputBorder = Color(0xFFF2F2F2);
  static const inputBorderFocused = Color(0xFF121212);
  static const grey100 = Color(0xFF333333);
  static const grey50 = Color(0xFFBFBFBF);
  static const barrierOverlay = Color.fromRGBO(97, 21, 71, 0.12);
  static const darkOverlay = Color.fromRGBO(0, 0, 0, 0.2);
  static const shadowMedium = Color.fromRGBO(0, 0, 0, 0.12);
}

class AppTextStyles {
  static TextStyle title = GoogleFonts.lato(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.titlePink,
  );

  static TextStyle body = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static TextStyle bodyError = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.errorRed,
  );

  static TextStyle bodyDisabled = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.disabledGrey,
  );

  static TextStyle input = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
    height: 16 / 14,
  );

  static TextStyle inputPlaceholder = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF595959),
    height: 16 / 14,
  );

  static TextStyle buttonText = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    height: 16 / 14,
  );

  static TextStyle buttonTextDark = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.background,
    height: 16 / 14,
  );
}

class AppDimensions {
  static const double buttonHeight = 40;
  static const double buttonRadius = 8;
  static const double inputHeight = 32;
  static const double inputRadius = 8;
  static const double cardRadius = 16;
  static const double otpBoxSize = 40;
  static const double otpBoxGap = 12;
  static const double cardPaddingH = 16;
  static const double cardPaddingTop = 24;
  static const double cardPaddingBottom = 48;
  static const double contentGap = 32;
  static const double sectionGap = 16;
  static const double textGap = 8;
}
