import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_logo.dart';

import '../widgets/build_dialog.dart';
import '../widgets/build_welcome_panel.dart';
import 'login_screen.dart';

class WhoAreYouScreen extends StatelessWidget {
  const WhoAreYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.all(ConstantDimens.page),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(child: AppLogo(height: 88.r)),
                      SizedBox(height: 18.r),
                      const Expanded(child: BuildWelcomePanel()),
                      SizedBox(height: 24.r),
                      Text(
                        'مرحبًا بك في تطبيق نبض',
                        style: ConstantStyles.display,
                      ),
                      SizedBox(height: 6.r),
                      Text(
                        'قم بتسجيل الدخول للاستمتاع بالميزات التي نقدمها، والبقاء بصحة جيدة!',
                        style: ConstantStyles.body,
                      ),
                      SizedBox(height: 24.r),
                      AppButton(
                        label: 'كـ طبيب',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 12.r),
                      AppButton(
                        label: 'كـ زائر (مريض)',
                        isPrimary: false,
                        onPressed: () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => const BuildDialog(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
