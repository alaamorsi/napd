import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/authorization/presentation/view_models/Register_cubit/states.dart';
import 'package:nabd/features/authorization/presentation/view_models/register_cubit/cubit.dart';

import '../widgets/build_auth_page.dart';
import '../widgets/build_credential_fields.dart';
import '../widgets/build_login_with_google.dart';
import '../widgets/build_register_dialog.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(
        title: '',
        canBack: true,
        backFunction: () {
          Navigator.pop(context);
        },
      ),
      body: BlocProvider(
        create: (context) => RegisterCubit(),
        child: BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (context, state) {
            if (state is RegisterProcessSuccessState) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const BuildRegisterDialog(),
              );
            } else if (state is RegisterProcessErrorState) {
              AppMessage.show(
                context,
                title: 'خطأ',
                message: 'حدث خطأ أثناء التسجيل',
                type: AppMessageType.error,
              );
            }
          },
          builder: (context, state) {
            final cubit = RegisterCubit.of(context);
            return BuildAuthPage(
              formKey: formKey,
              title: 'إنشاء حساب',
              children: [
                BuildEmailField(controller: emailController),
                SizedBox(height: 18.r),
                BuildPasswordField(
                  controller: passwordController,
                  isPassword: cubit.isPassword,
                  suffixIcon: cubit.suffixIcon,
                  suffixFunction: cubit.changeSecure,
                ),
                SizedBox(height: 26.r),
                AppButton(
                  label: 'إنشاء حساب',
                  isLoading: state is RegisterProcessLoadinState,
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      cubit.registerProcess(
                        emailController.text,
                        passwordController.text,
                      );
                    }
                  },
                ),
                const BuildLoginWithGoogle(),
                SizedBox(height: 14.r),
                BuildAuthSwitch(
                  question: 'لديك حساب بالفعل؟',
                  action: 'تسجيل الدخول',
                  onPressed: () {
                    Navigator.pop(context);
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
