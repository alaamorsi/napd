import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';
import 'package:nabd/core/widgets/app_message.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/view_models/states.dart';

class BuildPopMenu extends StatefulWidget {
  final String receiverId;
  const BuildPopMenu({super.key, required this.receiverId});

  @override
  State<BuildPopMenu> createState() => _BuildPopMenuState();
}

class _BuildPopMenuState extends State<BuildPopMenu> {
  int selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatStates>(
      listener: (context, state) {
        if (state is AddRateSuccessState) {
          Navigator.pop(context);
          AppMessage.show(
            context,
            title: 'تقييم',
            message: 'تم تقييم الطبيب بنجاح',
            type: AppMessageType.success,
          );
        } else if (state is AddRateErrorState) {
          Navigator.pop(context);
          AppMessage.show(
            context,
            title: 'تقييم',
            message: 'حدث خطأ أثناء تقييم الطبيب',
            type: AppMessageType.error,
          );
        }
      },
      builder: (context, state) {
        return AppDialog(
          title: 'هل ترغب في تقييم هذا الطبيب؟',
          actions: [
            AppButton(
              label: 'تأكيد',
              isLoading: state is AddRateLoadingState,
              onPressed: () async {
                await ChatCubit.of(
                  context,
                ).addRateMethod(widget.receiverId, selectedRating.toString());
              },
            ),
            AppButton(
              label: 'إلغاء',
              isPrimary: false,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
          child: Row(
            children: [
              for (var star = 1; star <= 5; star++)
                Expanded(child: _star(star)),
            ],
          ),
        );
      },
    );
  }

  Widget _star(int star) {
    final isFilled = star <= selectedRating;
    return Semantics(
      selected: star == selectedRating,
      child: IconButton(
        tooltip: '$star من 5',
        constraints: const BoxConstraints(minHeight: 52),
        padding: EdgeInsets.zero,
        onPressed: () => setState(() => selectedRating = star),
        icon: Icon(
          isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
          size: 40.r,
          color: isFilled ? ConstantColors.rating : ConstantColors.muted,
        ),
      ),
    );
  }
}
