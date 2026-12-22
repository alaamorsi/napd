import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Quiet centred note for a list with nothing in it.
class AppEmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  const AppEmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 32.r,
            backgroundColor: ConstantColors.secondaryColor,
            child: Icon(icon, size: 28.r, color: ConstantColors.link),
          ),
          SizedBox(height: 14.r),
          Text(message, style: ConstantStyles.body),
        ],
      ),
    );
  }
}
