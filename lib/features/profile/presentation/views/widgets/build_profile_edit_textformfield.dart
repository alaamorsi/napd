import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

class BuildProfileEditTextformfield extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController aboutController;
  const BuildProfileEditTextformfield({
    super.key,
    required this.nameController,
    required this.aboutController,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle = ConstantStyles.label.copyWith(color: ConstantColors.ink);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الاسم', style: labelStyle),
        SizedBox(height: 8.r),
        TextFormField(
          controller: nameController,
          style: ConstantStyles.text,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^[\u0600-\u06FF\s]+$')),
          ],
          validator: (String? value) {
            if (value == null || value.isEmpty) {
              return 'الرجاء إدخال الاسم';
            } else if (!RegExp(r'^[\u0600-\u06FF\s]+$').hasMatch(value)) {
              return 'يرجى إدخال حروف عربية فقط';
            }
            return null;
          },
          decoration: const InputDecoration(hintText: 'الاسم'),
        ),
        SizedBox(height: 18.r),
        Text('نبذة عنك', style: labelStyle),
        SizedBox(height: 8.r),
        TextFormField(
          controller: aboutController,
          style: ConstantStyles.text,
          validator: (String? value) {
            if (value == null || value.isEmpty) {
              return 'لا يمكن أن يكون هذا الحقل فارغًا';
            }
            return null;
          },
          minLines: 4,
          maxLines: 7,
          keyboardType: TextInputType.multiline,
          decoration: const InputDecoration(hintText: 'نبذة عنك'),
        ),
      ],
    );
  }
}
