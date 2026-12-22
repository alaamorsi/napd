import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_card.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/profile/presentation/view_models/cubit.dart';
import 'package:nabd/features/profile/presentation/view_models/states.dart';
import 'package:nabd/features/profile/presentation/views/widgets/build_profile_image.dart';

class BuildProfileDetails extends StatelessWidget {
  final UserModel model;
  const BuildProfileDetails({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Column(
          children: [
            const BuildProfileImage(),
            SizedBox(height: 16.r),
            Text(
              'د. ${model.name}',
              style: ConstantStyles.display,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.r),
            AppCard(
              padding: EdgeInsets.symmetric(horizontal: 12.r, vertical: 18.r),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: _Fact(
                        icon: Icons.star_rounded,
                        iconColor: ConstantColors.rating,
                        label: 'معدل التقييم',
                        value:
                            double.tryParse(model.rating)?.toStringAsFixed(1) ??
                            model.rating,
                      ),
                    ),
                    const VerticalDivider(),
                    Expanded(
                      child: _Fact(
                        icon: Icons.medical_services_outlined,
                        iconColor: ConstantColors.link,
                        label: 'التخصص',
                        value: model.specialty,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Fact extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  const _Fact({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24.r, color: iconColor),
        SizedBox(height: 6.r),
        Text(
          value,
          style: ConstantStyles.subtitle,
          textAlign: TextAlign.center,
        ),
        Text(label, style: ConstantStyles.label, textAlign: TextAlign.center),
      ],
    );
  }
}
