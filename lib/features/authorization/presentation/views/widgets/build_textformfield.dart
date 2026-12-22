import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

class BuildTextformfield extends StatelessWidget {
  final String label;
  final String title;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String? Function(String?)? validator;
  final bool? isPassword;
  final void Function()? suffixFunction;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  const BuildTextformfield({
    super.key,
    required this.label,
    required this.title,
    required this.prefixIcon,
    required this.validator,
    required this.controller,
    this.isPassword,
    this.suffixFunction,
    this.suffixIcon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: ConstantStyles.label.copyWith(color: ConstantColors.ink),
        ),
        SizedBox(height: 8.r),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          style: ConstantStyles.text,
          obscureText: isPassword ?? false,
          decoration: InputDecoration(
            hintText: title,
            prefixIcon: Icon(
              prefixIcon,
              size: 22.r,
              color: ConstantColors.link,
            ),
            suffixIcon:
                suffixIcon != null
                    ? IconButton(
                      onPressed: suffixFunction,
                      tooltip:
                          isPassword ?? false
                              ? 'إظهار كلمة المرور'
                              : 'إخفاء كلمة المرور',
                      icon: Icon(
                        suffixIcon,
                        size: 22.r,
                        color: ConstantColors.muted,
                      ),
                    )
                    : null,
          ),
        ),
      ],
    );
  }
}
