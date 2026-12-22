import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/views/screens/chat_details_screen.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doc_about.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doc_details_card.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final UserModel doctorModel;
  const DoctorDetailsScreen({super.key, required this.doctorModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(
        title: 'تفاصيل الطبيب',
        canBack: true,
        backFunction: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          ConstantDimens.page,
          4.r,
          ConstantDimens.page,
          24.r,
        ),
        child: Column(
          children: [
            BuildDocDetailsCard(doctorModel: doctorModel),
            SizedBox(height: 20.r),
            const Divider(),
            SizedBox(height: 20.r),
            BuildDocAbout(about: doctorModel.about),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            ConstantDimens.page,
            8.r,
            ConstantDimens.page,
            16.r,
          ),
          child: AppButton(
            label: 'بدء الدردشة',
            icon: Icon(
              Icons.forum_outlined,
              size: 22.r,
              color: ConstantColors.surface,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => BlocProvider(
                        create: (context) => ChatCubit(),
                        child: ChatDetailsScreen(
                          name: doctorModel.name,
                          receiverId: doctorModel.uId,
                          imageUrl: doctorModel.image,
                        ),
                      ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
