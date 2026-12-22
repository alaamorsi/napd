import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_card.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/core/widgets/rating_badge.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/home/presentation/views/screens/doctor_details_screen.dart';

/// Search result: photo, name, specialty and rating on one line.
class BuildDocTile extends StatelessWidget {
  final UserModel doctorModel;
  const BuildDocTile({super.key, required this.doctorModel});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(12.r),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DoctorDetailsScreen(doctorModel: doctorModel),
          ),
        );
      },
      child: Row(
        children: [
          ClipRRect(
            borderRadius: ConstantDimens.circular(ConstantDimens.radiusSmall),
            child: SizedBox(
              width: 72.r,
              height: 80.r,
              child: DoctorPhoto(
                image: doctorModel.image,
                topSpace: 6.r,
                zoom: 1.2,
              ),
            ),
          ),
          SizedBox(width: 14.r),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'د. ${doctorModel.name}',
                  style: ConstantStyles.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.r),
                Text(
                  doctorModel.specialty,
                  style: ConstantStyles.body,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 10.r),
          RatingBadge(rating: doctorModel.rating),
        ],
      ),
    );
  }
}
