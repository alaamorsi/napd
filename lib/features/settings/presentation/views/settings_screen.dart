import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/app_navigator.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/widgets/app_logo.dart';
import 'package:nabd/core/widgets/logout_widget.dart';
import 'package:nabd/core/widgets/settings_row.dart';
import 'package:nabd/features/profile/presentation/views/profile_screen.dart';
import 'package:nabd/features/settings/presentation/views/widgets/build_account_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isGuest = CacheHelper.getData(key: 'userName') == 'Guest';
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              ConstantDimens.page,
              2.r,
              ConstantDimens.page,
              24.r,
            ),
            child: Column(
              children: [
                BuildAccountCard(isGuest: isGuest),
                SizedBox(height: 16.r),
                if (!isGuest) ...[
                  SettingsRow(
                    icon: Icons.person_outline_rounded,
                    title: 'معلومات الملف الشخصي',
                    onTap: () {
                      AppNavigator.push(const ProfileScreen());
                    },
                  ),
                  SizedBox(height: 10.r),
                ],
                const LogoutWidget(),
                SizedBox(height: 32.r),
                const Spacer(),
                AppLogo(height: 60.r),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
