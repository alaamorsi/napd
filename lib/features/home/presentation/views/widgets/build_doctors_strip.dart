import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/widgets/app_empty_state.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doc_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Sideways list of doctor cards, with placeholders while it loads.
class BuildDoctorsStrip extends StatelessWidget {
  final List<UserModel> doctors;
  final bool isLoading;
  const BuildDoctorsStrip({
    super.key,
    required this.doctors,
    required this.isLoading,
  });

  /// Only its shape is seen: the skeleton paints over the text.
  static final UserModel _placeholder = UserModel.fromJson({
    'name': '----------',
    'specialty': '--------',
  });

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty && !isLoading) {
      return const AppEmptyState(
        icon: Icons.medical_services_outlined,
        message: 'لا يوجد',
      );
    }
    return Skeletonizer(
      enabled: isLoading,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: ConstantDimens.page),
        itemCount: isLoading ? 3 : doctors.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.r),
        itemBuilder:
            (context, index) => BuildDocCard(
              doctorModel: isLoading ? _placeholder : doctors[index],
            ),
      ),
    );
  }
}
