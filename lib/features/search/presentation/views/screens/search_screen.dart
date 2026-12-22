import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/widgets/app_empty_state.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_search_formfield.dart';
import 'package:nabd/features/search/presentation/view_model/cubit.dart';
import 'package:nabd/features/search/presentation/view_model/states.dart';
import 'package:nabd/features/search/presentation/views/widgets/build_doc_tile.dart';
import 'package:nabd/features/search/presentation/views/widgets/build_filter_button.dart';
import 'package:nabd/features/search/presentation/views/widgets/build_search_filter.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (BuildContext context) => SearchCubit()..searchAboutDoctor(query: ''),
      child: BlocConsumer<SearchCubit, SearchStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = SearchCubit.of(context);
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ConstantDimens.page),
                child: Row(
                  children: [
                    Expanded(
                      child: BuildSearchFormField(
                        hintText: switch (cubit.selectedFilter) {
                          'specialty' => 'ابحث بالتخصص',
                          'rating' => 'ابحث بالتقييم',
                          _ => 'ابحث بالاسم',
                        },
                        searchCubit: cubit,
                        filter: cubit.selectedFilter,
                      ),
                    ),
                    SizedBox(width: 10.r),
                    BuildFilterButton(
                      isActive: cubit.selectedFilter != 'default',
                      onPressed: () {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) {
                            return BlocProvider.value(
                              value: cubit,
                              child: const BuildSearchFilter(),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(child: _results(cubit, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _results(SearchCubit cubit, SearchStates state) {
    if (state is SearchAboutDoctorLoadingState) {
      return const Center(child: CircularProgressIndicator());
    }
    final doctors = cubit.searchAboutDoctorsList;
    if (doctors.isEmpty) {
      return const AppEmptyState(
        icon: Icons.search_off_rounded,
        message: 'لا يوجد',
      );
    }
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        ConstantDimens.page,
        16.r,
        ConstantDimens.page,
        20.r,
      ),
      itemCount: doctors.length,
      separatorBuilder: (context, index) => SizedBox(height: 10.r),
      itemBuilder:
          (context, index) => BuildDocTile(doctorModel: doctors[index]),
    );
  }
}
