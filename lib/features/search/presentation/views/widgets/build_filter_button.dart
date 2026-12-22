import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';

/// Opens the filter dialog. Filled while a filter other than name is chosen.
class BuildFilterButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback onPressed;
  const BuildFilterButton({
    super.key,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: 'البحث بواسطة',
      style: IconButton.styleFrom(
        fixedSize: Size.square(54.r),
        backgroundColor:
            isActive ? ConstantColors.ink : ConstantColors.secondaryColor,
        foregroundColor: isActive ? Colors.white : ConstantColors.ink,
        shape: RoundedRectangleBorder(
          borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
        ),
      ),
      icon: Icon(Icons.tune_rounded, size: 24.r),
    );
  }
}
