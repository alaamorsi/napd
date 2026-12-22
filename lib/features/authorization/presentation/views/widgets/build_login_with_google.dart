import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/images/constant_images.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/features/authorization/presentation/view_models/google_cubit/cubit.dart';
import 'package:nabd/features/authorization/presentation/view_models/google_cubit/states.dart';
import 'package:nabd/features/authorization/presentation/views/screen/first_doctor_information_screen.dart';
import 'package:nabd/features/layout/presentation/views/layout_screen.dart';

class BuildLoginWithGoogle extends StatelessWidget {
  const BuildLoginWithGoogle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 18.r),
        Row(
          spacing: 12.r,
          children: [
            const Expanded(child: Divider()),
            Text('أو', style: ConstantStyles.label),
            const Expanded(child: Divider()),
          ],
        ),
        SizedBox(height: 18.r),
        BlocProvider(
          create: (context) => GoogleCubit(),
          child: BlocConsumer<GoogleCubit, GoogleStates>(
            listener: (context, state) {
              if (state is LoginWithGoogleProcessSuccessState) {
                if (ConstantVariables.userData!.specialty.isEmpty) {
                  AppNavigator.pushReplacement(
                    const FirstDoctorInformationScreen(),
                  );
                } else {
                  AppNavigator.pushReplacement(const LayoutScreen());
                }
              } else if (state is LoginWithGoogleProcessErrorState) {
                AppMessage.show(
                  context,
                  title: 'خطأ',
                  message: 'حدث خطأ أثناء تسجيل الدخول',
                  type: AppMessageType.error,
                );
              }
            },
            builder: (context, state) {
              return AppButton(
                label: 'تسجيل الدخول بحساب جوجل',
                isPrimary: false,
                isLoading: state is LoginWithGoogleProcessLoadinState,
                icon: Image.asset(
                  ConstantImages.google,
                  width: 20.r,
                  height: 20.r,
                  excludeFromSemantics: true,
                ),
                onPressed: () {
                  GoogleCubit.of(context).loginWithGoogle();
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
