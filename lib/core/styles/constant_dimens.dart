import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// One radius scale and one page margin for the whole app.
abstract class ConstantDimens {
  static const double radiusSmall = 12;
  static const double radiusMedium = 16;
  static const double radiusLarge = 24;

  /// Smallest comfortable touch target.
  static const double touch = 48;

  static double get page => 20.r;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
}
