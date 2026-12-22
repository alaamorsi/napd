import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/authorization/presentation/views/screen/first_doctor_information_screen.dart';
import 'package:nabd/features/authorization/presentation/views/screen/register_screen.dart';
import 'package:nabd/features/authorization/presentation/views/screen/who_are_you_screen.dart';
import 'package:nabd/features/layout/presentation/views/layout_screen.dart';

import '../../view_models/login_cubit/cubit.dart';
import '../../view_models/login_cubit/states.dart';
import '../widgets/build_auth_page.dart';
import '../widgets/build_credential_fields.dart';
import '../widgets/build_login_with_google.dart';
import 'forget_password_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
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
          AppNavigator.pushReplacement(const WhoAreYouScreen());
        },
      ),
      body: BlocProvider(
        create: (context) => LoginCubit(),
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginProcessSuccessState) {
              if (ConstantVariables.userData!.specialty.isEmpty) {
                AppNavigator.pushReplacement(
                  const FirstDoctorInformationScreen(),
                );
              }
              AppNavigator.pushReplacement(const LayoutScreen());
            } else if (state is LoginProcessErrorState) {
              AppMessage.show(
                context,
                title: 'خطأ',
                message: 'خطأ في تسجيل الدخول',
                type: AppMessageType.error,
              );
            }
          },
          builder: (context, state) {
            final cubit = LoginCubit.of(context);
            return BuildAuthPage(
              formKey: formKey,
              title: 'تسجيل الدخول',
              children: [
                BuildEmailField(controller: emailController),
                SizedBox(height: 18.r),
                BuildPasswordField(
                  controller: passwordController,
                  isPassword: cubit.isPassword,
                  suffixIcon: cubit.suffixIcon,
                  suffixFunction: cubit.changeSecure,
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgetPasswordScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: const Text('نسيت كلمة المرور؟'),
                  ),
                ),
                SizedBox(height: 10.r),
                AppButton(
                  label: 'تسجيل الدخول',
                  isLoading: state is LoginProcessLoadingState,
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      cubit.loginProcess(
                        emailController.text,
                        passwordController.text,
                      );
                    }
                  },
                ),
                const BuildLoginWithGoogle(),
                SizedBox(height: 14.r),
                BuildAuthSwitch(
                  question: 'ليس لديك حساب؟',
                  action: 'سجل الآن',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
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
