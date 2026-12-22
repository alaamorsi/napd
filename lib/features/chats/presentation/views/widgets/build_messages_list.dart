import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/app_motion.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/utls/format_time.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/app_empty_state.dart';
import 'package:nabd/features/chats/data/models/message_model.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_day_label.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_message_card.dart';

/// Live conversation, split by day and grouped by sender.
class BuildMessagesList extends StatelessWidget {
  final String receiverId;
  const BuildMessagesList({super.key, required this.receiverId});

  @override
  Widget build(BuildContext context) {
    final cubit = ChatCubit.of(context);
    final userId =
        CacheHelper.getData(key: 'userName') == 'Guest'
            ? ConstantVariables.guestuId
            : ConstantVariables.uId;
    return StreamBuilder<List<MessageModel>>(
      stream: cubit.getMessagesStream(userId, receiverId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const AppEmptyState(
            icon: Icons.error_outline_rounded,
            message: 'حدث خطأ ما',
          );
        }
        final messages = snapshot.data;
        // Show nothing while waiting.
        if (messages == null) return const SizedBox.shrink();
        if (messages.isEmpty) {
          return const AppEmptyState(
            icon: Icons.forum_outlined,
            message: 'لا يوجد رسائل',
          );
        }
        final isReduced = AppMotion.isReduced(context);
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => AppMotion.scrollToEnd(
            cubit.scrollController,
            100,
            isReduced: isReduced,
          ),
        );
        return ListView.builder(
          key: const PageStorageKey<String>('chat_messages_list'),
          controller: cubit.scrollController,
          padding: EdgeInsets.symmetric(
            horizontal: ConstantDimens.page,
            vertical: 14.r,
          ),
          itemCount: messages.length,
          itemBuilder: (context, index) => _item(messages, index, userId),
        );
      },
    );
  }

  Widget _item(List<MessageModel> messages, int index, String userId) {
    final message = messages[index];
    final previous = index == 0 ? null : messages[index - 1];
    final next = index == messages.length - 1 ? null : messages[index + 1];
    final startsDay =
        previous == null || !FormatTime.isSameDay(previous.time, message.time);
    final endsGroup =
        next == null ||
        next.senderId != message.senderId ||
        !FormatTime.isSameDay(next.time, message.time);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (startsDay) BuildDayLabel(label: FormatTime.formatDay(message.time)),
        BuildMessageCard(
          message: message.message,
          time: message.time,
          isMine: message.senderId == userId,
          endsGroup: endsGroup,
        ),
      ],
    );
  }
}
