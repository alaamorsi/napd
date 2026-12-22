import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';

/// Who is signed in: the doctor's own details, or an anonymous visitor.
class BuildAccountCard extends StatelessWidget {
  final bool isGuest;
  const BuildAccountCard({super.key, required this.isGuest});

  @override
  Widget build(BuildContext context) {
    final doctor = isGuest ? null : ConstantVariables.userData;
    return ClipRRect(
      borderRadius: ConstantDimens.circular(ConstantDimens.radiusLarge),
      child: ColoredBox(
        color: ConstantColors.ink,
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Row(
            children: [
              PersonAvatar(
                image: doctor?.image ?? 3,
                size: 68.r,
                isGuest: isGuest,
              ),
              SizedBox(width: 16.r),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isGuest ? 'زائر (مريض)' : 'د. ${doctor?.name ?? ''}',
                      style: ConstantStyles.title.copyWith(color: Colors.white),
                    ),
                    SizedBox(height: 2.r),
                    Text(
                      isGuest
                          ? 'هويتك لا تظهر للأطباء'
                          : doctor?.specialty ?? '',
                      style: ConstantStyles.body.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
