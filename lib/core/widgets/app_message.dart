import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/app_motion.dart';

enum AppMessageType {
  success(Icons.check_circle_rounded, Color(0xFF7FD6CE)),
  error(Icons.error_rounded, Color(0xFFFFB4A8)),
  notice(Icons.info_rounded, Color(0xFFF2C57C));

  final IconData icon;
  final Color color;
  const AppMessageType(this.icon, this.color);
}

/// Short notice at the top of the screen. Completes when it is dismissed.
abstract class AppMessage {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    required AppMessageType type,
    int seconds = 3,
  }) {
    final duration = AppMotion.of(context, 350);
    return Flushbar<void>(
      textDirection: Directionality.of(context),
      backgroundColor: ConstantColors.ink,
      duration: Duration(seconds: seconds),
      animationDuration: duration,
      flushbarPosition: FlushbarPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
      icon: Icon(type.icon, color: type.color),
      titleText: Text(
        title,
        style: ConstantStyles.subtitle.copyWith(color: Colors.white),
      ),
      messageText: Text(
        message,
        style: ConstantStyles.body.copyWith(color: Colors.white),
      ),
    ).show(context);
  }
}
