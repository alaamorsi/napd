import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';

abstract class ConstantTheme {
  static final RoundedRectangleBorder _buttonShape = RoundedRectangleBorder(
    borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
  );

  static OutlineInputBorder _fieldBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
        borderSide: BorderSide(color: color, width: width),
      );

  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: ConstantColors.primaryColor,
      primary: ConstantColors.ink,
      onPrimary: Colors.white,
      secondary: ConstantColors.primaryColor,
      surface: ConstantColors.surface,
      onSurface: ConstantColors.ink,
      error: ConstantColors.danger,
      outline: ConstantColors.hairline,
    ),
    scaffoldBackgroundColor: ConstantColors.background,
    fontFamily: ConstantStyles.text.fontFamily,
    visualDensity: VisualDensity.standard,
    splashFactory: InkRipple.splashFactory,
    splashColor: ConstantColors.primaryColor.withValues(alpha: 0.10),
    highlightColor: ConstantColors.primaryColor.withValues(alpha: 0.05),
    dividerTheme: const DividerThemeData(
      color: ConstantColors.hairline,
      thickness: 1,
      space: 1,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: ConstantColors.primaryColor,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ConstantColors.primaryColor,
      selectionHandleColor: ConstantColors.primaryColor,
      selectionColor: ConstantColors.primaryColor.withValues(alpha: 0.25),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: ConstantColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ConstantColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: ConstantDimens.circular(ConstantDimens.radiusLarge),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: ConstantColors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
        side: const BorderSide(color: ConstantColors.hairline),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 54),
        padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 10),
        shape: _buttonShape,
        textStyle: ConstantStyles.subtitle,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ConstantColors.link,
        minimumSize: const Size(48, ConstantDimens.touch),
        shape: _buttonShape,
        textStyle: ConstantStyles.label.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ConstantColors.surface,
      hintStyle: ConstantStyles.text.copyWith(color: ConstantColors.muted),
      errorStyle: ConstantStyles.caption.copyWith(color: ConstantColors.danger),
      errorMaxLines: 2,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 15.r),
      border: _fieldBorder(ConstantColors.hairline),
      enabledBorder: _fieldBorder(ConstantColors.hairline),
      focusedBorder: _fieldBorder(ConstantColors.primaryColor, 1.5),
      errorBorder: _fieldBorder(ConstantColors.danger),
      focusedErrorBorder: _fieldBorder(ConstantColors.danger, 1.5),
    ),
  );
}
