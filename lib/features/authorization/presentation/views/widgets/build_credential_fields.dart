import 'package:flutter/material.dart';
import 'package:nabd/features/authorization/presentation/views/widgets/build_textformfield.dart';

class BuildEmailField extends StatelessWidget {
  final TextEditingController controller;
  const BuildEmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BuildTextformfield(
      controller: controller,
      label: 'البريد الإلكتروني',
      title: 'أدخل البريد الإلكتروني',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: (String? value) {
        if (value!.isEmpty) {
          return 'الرجاء إدخال البريد الإلكتروني';
        } else if (!value.contains('@')) {
          return 'الرجاء إدخال بريد إلكتروني صحيح';
        }
        return null;
      },
    );
  }
}

class BuildPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool isPassword;
  final IconData suffixIcon;
  final void Function() suffixFunction;
  const BuildPasswordField({
    super.key,
    required this.controller,
    required this.isPassword,
    required this.suffixIcon,
    required this.suffixFunction,
  });

  @override
  Widget build(BuildContext context) {
    return BuildTextformfield(
      controller: controller,
      label: 'كلمة المرور',
      title: 'أدخل كلمة المرور',
      prefixIcon: Icons.lock_outline_rounded,
      validator: (String? value) {
        if (value!.isEmpty) {
          return 'الرجاء إدخال كلمة المرور';
        } else if (value.length < 6) {
          return 'كلمة المرور يجب ألا تقل عن 6 أحرف';
        }
        return null;
      },
      isPassword: isPassword,
      suffixIcon: suffixIcon,
      suffixFunction: suffixFunction,
    );
  }
}
