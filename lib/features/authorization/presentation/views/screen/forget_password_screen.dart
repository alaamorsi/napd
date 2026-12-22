import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';

import '../../view_models/login_cubit/cubit.dart';
import '../../view_models/login_cubit/states.dart';
import '../widgets/build_auth_page.dart';
import '../widgets/build_credential_fields.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(
        title: 'إعادة تعيين كلمة المرور',
        canBack: true,
        backFunction: () {
          Navigator.pop(context);
        },
      ),
      body: BlocProvider(
        create: (context) => LoginCubit(),
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) async {
            if (state is ResetForgotPasswordSuccessState) {
              await AppMessage.show(
                context,
                title: 'نجاح',
                message:
                    'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني',
                type: AppMessageType.success,
              );
              if (context.mounted) {
                Navigator.pop(context);
              }
            } else if (state is ResetForgotPasswordErrorState) {
              await AppMessage.show(
                context,
                title: 'خطأ',
                message: 'خطأ في إرسال رابط إعادة تعيين كلمة المرور',
                type: AppMessageType.error,
              );
              if (context.mounted) {
                Navigator.pop(context);
              }
            }
          },
          builder: (context, state) {
            LoginCubit cubit = LoginCubit.of(context);
            return BuildAuthPage(
              formKey: formKey,
              title: 'نسيت كلمة المرور؟',
              description:
                  'إذا كنت قد نسيت كلمة المرور، أدخل بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيينها.',
              children: [
                BuildEmailField(controller: emailController),
                SizedBox(height: 26.r),
                AppButton(
                  label: 'إرسال',
                  isLoading: state is ResetForgotPasswordLoadingState,
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      await cubit.resetPassword(emailController.text);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
