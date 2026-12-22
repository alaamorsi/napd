import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Shared dialog frame: centred title, content, then a row of actions.
class AppDialog extends StatelessWidget {
  final String title;
  final Widget? child;
  final List<Widget> actions;
  const AppDialog({
    super.key,
    required this.title,
    required this.actions,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.r, 28.r, 20.r, 20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: ConstantStyles.title,
              textAlign: TextAlign.center,
            ),
            if (child != null) ...[SizedBox(height: 20.r), child!],
            SizedBox(height: 28.r),
            Row(
              spacing: 12.r,
              children: [for (final action in actions) Expanded(child: action)],
            ),
          ],
        ),
      ),
    );
  }
}
