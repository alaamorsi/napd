import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:nabd/core/utls/cache_helper.dart';
import 'package:nabd/core/variables/constant_variables.dart';
import 'package:nabd/core/widgets/settings_row.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/authorization/presentation/views/screen/login_screen.dart';

class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      icon: Icons.logout_rounded,
      title: 'تسجيل الخروج',
      isDanger: true,
      onTap: () async {
        ConstantVariables.uId = '';
        await CacheHelper.removeData(key: 'uId');
        await CacheHelper.removeData(key: 'userName');
        await Hive.box<UserModel>('userModel').clear();
        if (!context.mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
          (route) => false,
        );
      },
    );
  }
}
