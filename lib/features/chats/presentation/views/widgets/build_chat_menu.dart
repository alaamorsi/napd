import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_pop_menu.dart';

/// Overflow menu of a patient's chat, with the option to rate the doctor.
class BuildChatMenu extends StatelessWidget {
  final String receiverId;
  const BuildChatMenu({super.key, required this.receiverId});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded, color: ConstantColors.ink),
      position: PopupMenuPosition.under,
      onSelected: (value) {
        if (value == 'تقييم') {
          var cubit = ChatCubit.of(context);
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return BlocProvider.value(
                value: cubit,
                child: BuildPopMenu(receiverId: receiverId),
              );
            },
          );
        }
      },
      itemBuilder:
          (BuildContext context) => [
            PopupMenuItem(
              value: 'تقييم',
              child: Row(
                spacing: 10,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 22,
                    color: ConstantColors.rating,
                  ),
                  Text('تقييم', style: ConstantStyles.subtitle),
                ],
              ),
            ),
          ],
    );
  }
}
