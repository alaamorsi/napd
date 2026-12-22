import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/core/widgets/rating_badge.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';

/// Large portrait with the doctor's name, specialty and rating below.
class BuildDocDetailsCard extends StatelessWidget {
  final UserModel doctorModel;
  const BuildDocDetailsCard({super.key, required this.doctorModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: ConstantDimens.circular(ConstantDimens.radiusLarge),
          child: SizedBox(
            height: 300.r,
            child: DoctorPhoto(image: doctorModel.image, topSpace: 24.r),
          ),
        ),
        SizedBox(height: 20.r),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('د. ${doctorModel.name}', style: ConstantStyles.display),
                  Text(
                    doctorModel.specialty,
                    style: ConstantStyles.subtitle.copyWith(
                      color: ConstantStyles.body.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.r),
            Padding(
              padding: EdgeInsets.only(top: 7.r),
              child: RatingBadge(rating: doctorModel.rating),
            ),
          ],
        ),
      ],
    );
  }
}
