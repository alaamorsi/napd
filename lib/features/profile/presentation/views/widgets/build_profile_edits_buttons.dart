import 'package:flutter/material.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/settings_row.dart';

import '../profile_editing_screen.dart';

class BuildProfileEditsButtons extends StatelessWidget {
  const BuildProfileEditsButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      icon: Icons.person_outline_rounded,
      title: 'الملف الشخصي',
      description: 'تعديل الملف الشخصي',
      onTap: () {
        AppNavigator.pushReplacement(
          ProfileEditingScreen(
            name: ConstantVariables.userData!.name,
            specialty: ConstantVariables.userData!.specialty,
            about: ConstantVariables.userData!.about,
          ),
        );
      },
    );
  }
}
