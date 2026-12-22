import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Heading of a main tab. A second line in [title] becomes the quieter
/// supporting text.
class TabHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const TabHeader({super.key, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    final lines = title.split('\n').map((line) => line.trim()).toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ConstantDimens.page,
        16.r,
        ConstantDimens.page,
        14.r,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(lines.first, style: ConstantStyles.display),
                ),
                if (lines.length > 1)
                  Text(lines.skip(1).join(' '), style: ConstantStyles.body),
              ],
            ),
          ),
          if (trailing != null) ...[SizedBox(width: 12.r), trailing!],
        ],
      ),
    );
  }
}
