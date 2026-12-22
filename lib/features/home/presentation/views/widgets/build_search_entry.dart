import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/features/layout/presentation/view_models/cubit.dart';

/// Looks like the search field and opens the search tab.
class BuildSearchEntry extends StatelessWidget {
  const BuildSearchEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: ConstantColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
          side: const BorderSide(color: ConstantColors.hairline),
        ),
        child: InkWell(
          onTap: () => LayoutCubit.of(context).changeNavBar(1),
          child: Container(
            constraints: BoxConstraints(minHeight: 52.r),
            padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 8.r),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: 24.r,
                  color: ConstantColors.link,
                ),
                SizedBox(width: 10.r),
                Expanded(
                  child: Text(
                    'ابحث عن الطبيب',
                    style: ConstantStyles.text.copyWith(
                      color: ConstantColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
