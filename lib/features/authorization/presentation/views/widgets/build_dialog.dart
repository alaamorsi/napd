import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';
import 'package:nabd/features/authorization/presentation/view_models/guest_cubit/cubit.dart';
import 'package:nabd/features/authorization/presentation/view_models/guest_cubit/states.dart';
import 'package:nabd/features/layout/presentation/views/layout_screen.dart';

class BuildDialog extends StatelessWidget {
  const BuildDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GuestCubit(),
      child: BlocConsumer<GuestCubit, GuestStates>(
        listener: (context, state) {
          if (state is GuestLoginSuccessState) {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LayoutScreen()),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is GuestLoginLoadingState;
          return AppDialog(
            title: 'تسجيل الدخول كـ زائر (مريض)',
            actions: [
              AppButton(
                label: 'استمرار',
                isLoading: isLoading,
                onPressed: () {
                  GuestCubit.of(context).loginAsGuest();
                },
              ),
              if (!isLoading)
                AppButton(
                  label: 'إلغاء',
                  isPrimary: false,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
