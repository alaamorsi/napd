import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';

import '../screens/chat_details_screen.dart';

class BuildChatItem extends StatelessWidget {
  final String name;
  final String specialty;
  final int imageUrl;
  final String receiverId;
  const BuildChatItem({
    super.key,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.receiverId,
  });

  @override
  Widget build(BuildContext context) {
    final isDoctor = CacheHelper.getData(key: 'userName') == 'doctor';
    return InkWell(
      onTap: () {
        final chatCubit = BlocProvider.of<ChatCubit>(context);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => BlocProvider.value(
                  value: chatCubit,
                  child: ChatDetailsScreen(
                    name: name,
                    receiverId: receiverId,
                    imageUrl: imageUrl,
                  ),
                ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ConstantDimens.page,
          vertical: 12.r,
        ),
        child: Row(
          children: [
            PersonAvatar(image: imageUrl, size: 60.r, isGuest: true),
            SizedBox(width: 14.r),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isDoctor ? name : 'د. $name',
                    style: ConstantStyles.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (specialty.isNotEmpty)
                    Text(
                      specialty,
                      style: ConstantStyles.body,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            SizedBox(width: 10.r),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.r,
              color: ConstantColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
