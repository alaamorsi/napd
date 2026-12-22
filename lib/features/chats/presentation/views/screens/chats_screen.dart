import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/widgets/app_empty_state.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/chats/presentation/view_models/states.dart';

import '../widgets/build_chat_item.dart';
import '../widgets/build_search_formfield.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isGuest = CacheHelper.getData(key: 'userName') == 'Guest';
    return BlocProvider(
      create:
          (BuildContext context) =>
              isGuest
                  ? (ChatCubit()..getDoctors())
                  : (ChatCubit()..getClients()),
      child: BlocConsumer<ChatCubit, ChatStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = ChatCubit.of(context);
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  ConstantDimens.page,
                  0,
                  ConstantDimens.page,
                  8.r,
                ),
                child: BuildSearchFormField(hintText: 'بحث', chatCubit: cubit),
              ),
              Expanded(child: _chats(cubit, state, isGuest)),
            ],
          );
        },
      ),
    );
  }

  Widget _chats(ChatCubit cubit, ChatStates state, bool isGuest) {
    if (state is GetClientsIdLoadingState ||
        state is GetDoctorsIdLoadingState ||
        state is SearchDoctorsLoadingState ||
        state is SearchClientsLoadingState) {
      return const Center(child: CircularProgressIndicator());
    }
    final count = isGuest ? cubit.doctors.length : cubit.clients.length;
    if (count == 0) {
      return const AppEmptyState(
        icon: Icons.forum_outlined,
        message: 'لا يوجد رسائل',
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 16.r),
      itemCount: count,
      separatorBuilder:
          (context, index) =>
              Divider(indent: 94.r, endIndent: ConstantDimens.page),
      itemBuilder: (context, index) {
        if (isGuest) {
          final doctor = cubit.doctors[index];
          return BuildChatItem(
            name: doctor.name,
            specialty: doctor.specialty,
            receiverId: doctor.uId,
            imageUrl: doctor.image,
          );
        }
        final client = cubit.clients[index];
        return BuildChatItem(
          name: client['name'],
          specialty: '',
          receiverId: client['uId'],
          imageUrl: 3,
        );
      },
    );
  }
}
