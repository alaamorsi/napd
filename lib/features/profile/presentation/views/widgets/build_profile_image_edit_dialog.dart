import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/utls/app_motion.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';

/// Picks one of the ready-made photos. [ProfileCubit] saves it, and
/// `BuildProfileImage` closes this dialog when that succeeds.
class BuildProfileImageEditDialog extends StatelessWidget {
  const BuildProfileImageEditDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileStates>(
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        return AppDialog(
          title: 'اختر الصورة',
          actions: [
            AppButton(
              label: 'تأكيد',
              isLoading: state is ProfileUpdateUserDataLoadinState,
              onPressed: () async {
                await cubit.updateUserData(image: cubit.selectImage);
              },
            ),
          ],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (
                var i = 0;
                i < ConstantVariables.profileimagesList.length;
                i++
              )
                _PhotoOption(
                  image: i,
                  isSelected: cubit.selectImage == i,
                  onTap: () => cubit.selectImageMethod(i),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _PhotoOption extends StatelessWidget {
  final int image;
  final bool isSelected;
  final VoidCallback onTap;
  const _PhotoOption({
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: 'الصورة ${image + 1}',
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: AnimatedContainer(
          duration: AppMotion.of(context, 150),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              width: 3,
              color:
                  isSelected
                      ? ConstantColors.primaryColor
                      : ConstantColors.surface,
            ),
          ),
          child: PersonAvatar(image: image, size: 70.r),
        ),
      ),
    );
  }
}
