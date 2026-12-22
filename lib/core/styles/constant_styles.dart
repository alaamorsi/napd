import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nabd/core/colors/constant_colors.dart';

/// Type scale. These are getters so sizes follow the current screen size.
abstract class ConstantStyles {
  /// The app typeface. Tests replace it to avoid loading a font.
  static TextStyle Function(TextStyle style) font =
      (style) => GoogleFonts.ibmPlexSansArabic(textStyle: style);

  static TextStyle get display =>
      _style(26, FontWeight.w700, ConstantColors.ink, 1.35);
  static TextStyle get title =>
      _style(18, FontWeight.w700, ConstantColors.ink, 1.4);
  static TextStyle get subtitle =>
      _style(16, FontWeight.w600, ConstantColors.ink, 1.45);
  static TextStyle get text =>
      _style(15, FontWeight.w400, ConstantColors.ink, 1.6);
  static TextStyle get body =>
      _style(14, FontWeight.w400, ConstantColors.muted, 1.6);
  static TextStyle get label =>
      _style(13, FontWeight.w500, ConstantColors.muted, 1.4);
  static TextStyle get caption =>
      _style(12, FontWeight.w400, ConstantColors.muted, 1.4);

  static TextStyle _style(
    double size,
    FontWeight weight,
    Color color,
    double height,
  ) => font(
    TextStyle(
      fontSize: size.sp,
      fontWeight: weight,
      color: color,
      height: height,
    ),
  );
}
