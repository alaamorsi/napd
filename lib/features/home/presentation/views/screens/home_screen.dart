import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/features/home/presentation/view_models/cubit.dart';
import 'package:nabd/features/home/presentation/view_models/states.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_ad_card.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doctors_strip.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_search_entry.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getDoctors(),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {},
        builder: (context, state) {
          final page = EdgeInsets.symmetric(horizontal: ConstantDimens.page);
          final textGrowth = MediaQuery.textScalerOf(context).scale(1) - 1;
          return LayoutBuilder(
            builder: (context, constraints) {
              // The doctor cards take the height the rest of the page leaves.
              final used = 319.r + 190.r * textGrowth;
              final cardHeight = (constraints.maxHeight - used).clamp(
                236.r + 60.r * textGrowth,
                360.r,
              );
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: page, child: const BuildSearchEntry()),
                    SizedBox(height: 16.r),
                    const BuildAdCard(),
                    SizedBox(height: 22.r),
                    Padding(
                      padding: page,
                      child: Semantics(
                        header: true,
                        child: Text(
                          'أعلى الأطباء تقييمًا',
                          style: ConstantStyles.title,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.r),
                    SizedBox(
                      height: cardHeight,
                      child: BuildDoctorsStrip(
                        doctors: HomeCubit.of(context).doctorsList,
                        isLoading: state is GetAllDoctorsLoadingState,
                      ),
                    ),
                    SizedBox(height: 18.r),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
