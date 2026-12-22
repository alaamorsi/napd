import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_logo.dart';

/// Shared body of the account screens: logo, heading, then the form.
class BuildAuthPage extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String title;
  final String? description;
  final List<Widget> children;
  const BuildAuthPage({
    super.key,
    required this.formKey,
    required this.title,
    required this.children,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        ConstantDimens.page,
        8.r,
        ConstantDimens.page,
        28.r,
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppLogo(height: 76.r),
            ),
            SizedBox(height: 24.r),
            Semantics(
              header: true,
              child: Text(title, style: ConstantStyles.display),
            ),
            if (description != null) ...[
              SizedBox(height: 6.r),
              Text(description!, style: ConstantStyles.body),
            ],
            SizedBox(height: 24.r),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Question followed by a link, e.g. "no account? register now".
class BuildAuthSwitch extends StatelessWidget {
  final String question;
  final String action;
  final VoidCallback onPressed;
  const BuildAuthSwitch({
    super.key,
    required this.question,
    required this.action,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: ConstantStyles.body),
        TextButton(onPressed: onPressed, child: Text(action)),
      ],
    );
  }
}
