import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_image_edit_dialog.dart';

class BuildProfileImage extends StatelessWidget {
  const BuildProfileImage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileStates>(
      listener: (context, state) async {
        var cubit = ProfileCubit.of(context);

        if (state is ProfileUpdateUserDataSuccessState) {
          await cubit.getUserData();

          if (context.mounted) {
            Navigator.pop(context);
            AppMessage.show(
              context,
              title: 'تحديث الصورة الشخصية',
              message: 'تم تحديث الصورة بنجاح',
              type: AppMessageType.success,
            );
          }
        } else if (state is ProfileUpdateUserDataErrorState) {
          if (context.mounted) {
            AppMessage.show(
              context,
              title: 'تحديث الصورة الشخصية',
              message: 'فشل تحديث الصورة',
              type: AppMessageType.error,
            );
          }
        }
      },
      builder: (context, state) {
        return Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            Padding(
              padding: EdgeInsets.all(4.r),
              child: PersonAvatar(
                image: ConstantVariables.userData!.image,
                size: 136.r,
              ),
            ),
            IconButton(
              onPressed: () {
                var cubit = ProfileCubit.of(context);
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return BlocProvider.value(
                      value: cubit,
                      child: const BuildProfileImageEditDialog(),
                    );
                  },
                );
              },
              tooltip: 'تحديث الصورة الشخصية',
              style: IconButton.styleFrom(
                fixedSize: const Size.square(ConstantDimens.touch),
                backgroundColor: ConstantColors.ink,
                foregroundColor: Colors.white,
                side: const BorderSide(
                  color: ConstantColors.background,
                  width: 3,
                ),
              ),
              icon: const Icon(Icons.camera_alt_outlined, size: 20),
            ),
          ],
        );
      },
    );
  }
}
