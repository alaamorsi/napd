import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Names the day above its first message.
class BuildDayLabel extends StatelessWidget {
  final String label;
  const BuildDayLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 4.r, bottom: 14.r),
      child: Row(
        spacing: 12.r,
        children: [
          const Expanded(child: Divider()),
          Text(label, style: ConstantStyles.caption),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }
}
