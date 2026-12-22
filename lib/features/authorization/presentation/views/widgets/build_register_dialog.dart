import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/images/constant_images.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';

class BuildRegisterDialog extends StatelessWidget {
  const BuildRegisterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: 'تم إنشاء الحساب بنجاح!',
      actions: [
        AppButton(
          label: 'تسجيل الدخول',
          onPressed: () {
            // Close the dialog, then go back to the login screen.
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),
      ],
      child: Column(
        children: [
          CircleAvatar(
            radius: 40.r,
            backgroundColor: ConstantColors.secondaryColor,
            child: Image.asset(
              ConstantImages.success,
              width: 38.r,
              excludeFromSemantics: true,
            ),
          ),
          SizedBox(height: 18.r),
          Text(
            'لإكمال عملية التسجيل، يرجى فتح البريد الإلكتروني الذي أدخلته والضغط على رابط التفعيل. بعد التحقق، يمكنك تسجيل الدخول والاستمتاع بتجربتك معنا!',
            style: ConstantStyles.body,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
