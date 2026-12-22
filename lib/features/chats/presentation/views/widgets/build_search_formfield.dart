import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';
import 'package:nabd/features/search/presentation/view_model/cubit.dart';

class BuildSearchFormField extends StatefulWidget {
  final ChatCubit? chatCubit;
  final SearchCubit? searchCubit;
  final String? filter; // default | specialty | rating
  final String hintText;
  const BuildSearchFormField({
    super.key,
    required this.hintText,
    this.filter,
    this.chatCubit,
    this.searchCubit,
  });

  @override
  State<BuildSearchFormField> createState() => _BuildSearchFormFieldState();
}

class _BuildSearchFormFieldState extends State<BuildSearchFormField> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _search() {
    final query = searchController.text;
    final chatCubit = widget.chatCubit;
    if (chatCubit != null) {
      CacheHelper.getData(key: 'userName') == 'doctor'
          ? chatCubit.searchChatClients(query: query)
          : chatCubit.searchChatDoctors(query: query);
    }
    widget.searchCubit?.searchAboutDoctor(
      query: query,
      filter: widget.filter ?? 'default',
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: searchController,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: (_) => _search(),
      style: ConstantStyles.text,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: IconButton(
          onPressed: _search,
          tooltip: 'بحث',
          icon: Icon(
            Icons.search_rounded,
            color: ConstantColors.link,
            size: 24.r,
          ),
        ),
      ),
    );
  }
}
