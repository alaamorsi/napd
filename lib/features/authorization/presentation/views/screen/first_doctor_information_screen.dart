import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/layout/presentation/views/layout_screen.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_edit_textformfield.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_specialty_field.dart';

class FirstDoctorInformationScreen extends StatefulWidget {
  const FirstDoctorInformationScreen({super.key});

  @override
  State<FirstDoctorInformationScreen> createState() =>
      _FirstDoctorInformationScreenState();
}

class _FirstDoctorInformationScreenState
    extends State<FirstDoctorInformationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController aboutController = TextEditingController();
  final fromKey = GlobalKey<FormState>();
  String selectedSpecialty = BuildSpecialtyField.specialties.first;

  Future<void> _save(BuildContext context) async {
    if (fromKey.currentState!.validate()) {
      await ProfileCubit.of(context).updateUserData(
        name: nameController.text,
        about: aboutController.text,
        specialty: selectedSpecialty,
      );
      ConstantVariables.userData!.name = nameController.text;
      ConstantVariables.userData!.about = aboutController.text;
      ConstantVariables.userData!.specialty = selectedSpecialty;
      await ConstantVariables.userData!.save();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DefaultAppbar(title: 'معلوماتك الأساسية', canBack: false),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          ConstantDimens.page,
          8.r,
          ConstantDimens.page,
          32.r,
        ),
        child: Form(
          key: fromKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BuildProfileEditTextformfield(
                nameController: nameController,
                aboutController: aboutController,
              ),
              SizedBox(height: 18.r),
              BuildSpecialtyField(
                value: selectedSpecialty,
                onChanged: (value) {
                  setState(() {
                    selectedSpecialty = value;
                  });
                },
              ),
              SizedBox(height: 28.r),
              BlocProvider(
                create: (context) => ProfileCubit(),
                child: BlocConsumer<ProfileCubit, ProfileStates>(
                  listener: (context, state) async {
                    if (state is ProfileUpdateUserDataSuccessState) {
                      await AppMessage.show(
                        context,
                        title: 'نجاح',
                        message: 'تم حفظ المعلومات بنجاح',
                        type: AppMessageType.success,
                      );
                      AppNavigator.pushAndRemoveUntil(const LayoutScreen());
                    }
                  },
                  builder:
                      (context, state) => AppButton(
                        label: 'حفظ المعلومات',
                        isLoading: state is ProfileUpdateUserDataLoadinState,
                        onPressed: () => _save(context),
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
