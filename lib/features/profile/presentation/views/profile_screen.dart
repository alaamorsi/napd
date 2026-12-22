import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_details.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_edits_buttons.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(
        title: 'معلومات الملف الشخصي',
        canBack: true,
        backFunction: () {
          Navigator.pop(context);
        },
      ),
      body: BlocProvider(
        create: (context) => ProfileCubit(),
        child: BlocConsumer<ProfileCubit, ProfileStates>(
          listener: (context, state) {},
          builder: (context, state) {
            return ListView(
              padding: EdgeInsets.fromLTRB(
                ConstantDimens.page,
                12.r,
                ConstantDimens.page,
                24.r,
              ),
              children: [
                BuildProfileDetails(model: ConstantVariables.userData!),
                SizedBox(height: 12.r),
                const BuildProfileEditsButtons(),
              ],
            );
          },
        ),
      ),
    );
  }
}
