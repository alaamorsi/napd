import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';
import 'package:nabd/features/profile/presentation/views/profile_screen.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_edit_textformfield.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_specialty_field.dart';

class ProfileEditingScreen extends StatefulWidget {
  final String name;
  final String about;
  final String? specialty;
  const ProfileEditingScreen({
    super.key,
    required this.name,
    required this.specialty,
    required this.about,
  });

  @override
  State<ProfileEditingScreen> createState() => _ProfileEditingScreenState();
}

class _ProfileEditingScreenState extends State<ProfileEditingScreen> {
  late String selectedSpecialty;
  TextEditingController nameController = TextEditingController();
  TextEditingController aboutController = TextEditingController();
  final fromKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController.text = widget.name;
    aboutController.text = widget.about;
    selectedSpecialty =
        widget.specialty == ''
            ? BuildSpecialtyField.specialties[0]
            : widget.specialty!;
  }

  Future<void> _save(BuildContext context) async {
    if (!fromKey.currentState!.validate()) return;
    if (nameController.text.trim() != widget.name.trim() ||
        aboutController.text.trim() != widget.about.trim() ||
        selectedSpecialty != widget.specialty) {
      await ProfileCubit.of(context).updateUserData(
        name: nameController.text,
        about: aboutController.text,
        specialty: selectedSpecialty,
      );
      ConstantVariables.userData!.name = nameController.text;
      ConstantVariables.userData!.about = aboutController.text;
      ConstantVariables.userData!.specialty = selectedSpecialty;
      await ConstantVariables.userData!.save();
    } else {
      AppMessage.show(
        context,
        title: 'تحديث البيانات',
        message: 'لا يوجد أي تغييرات',
        type: AppMessageType.notice,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(
        title: 'تعديل معلومات الملف الشخصي',
        canBack: true,
        backFunction: () {
          AppNavigator.pushReplacement(const ProfileScreen());
        },
      ),
      body: BlocProvider(
        create: (context) => ProfileCubit(),
        child: BlocConsumer<ProfileCubit, ProfileStates>(
          listener: (context, state) {
            if (state is ProfileUpdateUserDataSuccessState) {
              AppMessage.show(
                context,
                title: 'تحديث البيانات',
                message: 'تم تحديث البيانات بنجاح',
                type: AppMessageType.success,
                seconds: 2,
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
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
                    AppButton(
                      label: 'حفظ التغييرات',
                      isLoading: state is ProfileUpdateUserDataLoadinState,
                      onPressed: () => _save(context),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
