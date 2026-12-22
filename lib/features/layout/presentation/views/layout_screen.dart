import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/widgets/app_logo.dart';
import 'package:nabd/core/widgets/tab_header.dart';
import 'package:nabd/features/home/presentation/views/screens/home_screen.dart';
import 'package:nabd/features/layout/presentation/views/widgets/build_bottom_nav.dart';

import '../view_models/cubit.dart';
import '../view_models/states.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LayoutCubit(),
      child: BlocConsumer<LayoutCubit, LayoutState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = LayoutCubit.of(context);
          final screen = cubit.screens[cubit.currentIndex];
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.dark,
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              body: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    TabHeader(
                      title: cubit.listAppBars[cubit.currentIndex]['title'],
                      trailing:
                          screen is HomeScreen ? AppLogo(height: 44.r) : null,
                    ),
                    Expanded(child: screen),
                  ],
                ),
              ),
              bottomNavigationBar: BuildBottomNav(
                labels: cubit.items,
                icons: cubit.icons,
                currentIndex: cubit.currentIndex,
                onTap: cubit.changeNavBar,
              ),
            ),
          );
        },
      ),
    );
  }
}
