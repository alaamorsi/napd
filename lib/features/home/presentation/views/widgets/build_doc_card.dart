import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_card.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/core/widgets/rating_badge.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';

import '../screens/doctor_details_screen.dart';

/// Portrait card. The photo takes whatever height the text leaves.
class BuildDocCard extends StatelessWidget {
  final UserModel doctorModel;
  const BuildDocCard({super.key, required this.doctorModel});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148.r,
      child: AppCard(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => DoctorDetailsScreen(doctorModel: doctorModel),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: DoctorPhoto(image: doctorModel.image, topSpace: 14.r),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12.r, 10.r, 12.r, 12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'د. ${doctorModel.name}',
                    style: ConstantStyles.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          doctorModel.specialty,
                          style: ConstantStyles.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8.r),
                      RatingBadge(rating: doctorModel.rating, isFramed: false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
