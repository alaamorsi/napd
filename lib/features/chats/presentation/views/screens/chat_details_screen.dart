import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/core/widgets/doctor_photo.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/view_models/states.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_chat_menu.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_chat_text_field.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_messages_list.dart';

class ChatDetailsScreen extends StatelessWidget {
  final String name;
  final String receiverId;
  final int imageUrl;
  const ChatDetailsScreen({
    super.key,
    required this.name,
    required this.receiverId,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final isGuest = CacheHelper.getData(key: 'userName').toString() == 'Guest';
    return Scaffold(
      appBar: DefaultAppbar(
        title: isGuest ? 'د. $name' : name,
        avatar: PersonAvatar(image: imageUrl, size: 44, isGuest: true),
        canBack: true,
        backFunction: () {
          ChatCubit.of(context).getDoctors().then((_) {
            // ignore: use_build_context_synchronously
            Navigator.pop(context);
          });
        },
        actionWidget: isGuest ? BuildChatMenu(receiverId: receiverId) : null,
      ),
      resizeToAvoidBottomInset: true,
      body: BlocConsumer<ChatCubit, ChatStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Column(
            children: [
              const Divider(),
              Expanded(child: BuildMessagesList(receiverId: receiverId)),
              BuildChatTextField(
                receiverId: receiverId,
                name: name,
                imageUrl: imageUrl,
              ),
            ],
          );
        },
      ),
    );
  }
}
