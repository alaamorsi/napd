import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_card.dart';

/// Tappable line with an icon, a title and an optional description.
class SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? description;
  final bool isDanger;
  final VoidCallback onTap;
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.description,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDanger ? ConstantColors.danger : ConstantColors.ink;
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color:
                  isDanger
                      ? ConstantColors.dangerSoft
                      : ConstantColors.secondaryColor,
              borderRadius: ConstantDimens.circular(ConstantDimens.radiusSmall),
            ),
            child: Icon(
              icon,
              size: 22.r,
              color: isDanger ? ConstantColors.danger : ConstantColors.link,
            ),
          ),
          SizedBox(width: 14.r),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ConstantStyles.subtitle.copyWith(color: color),
                ),
                if (description != null)
                  Text(description!, style: ConstantStyles.label),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, size: 16.r, color: color),
        ],
      ),
    );
  }
}
