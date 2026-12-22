import 'package:flutter/material.dart';

/// Motion that switches off when the user asks the system for less of it.
abstract class AppMotion {
  static bool isReduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static Duration of(BuildContext context, int milliseconds) =>
      isReduced(context)
          ? Duration.zero
          : Duration(milliseconds: milliseconds);

  static void scrollToEnd(
    ScrollController controller,
    int milliseconds, {
    required bool isReduced,
  }) {
    if (!controller.hasClients) return;
    final end = controller.position.maxScrollExtent;
    if (isReduced) return controller.jumpTo(end);
    controller.animateTo(
      end,
      duration: Duration(milliseconds: milliseconds),
      curve: Curves.easeOut,
    );
  }
}
