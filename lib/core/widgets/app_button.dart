import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';

/// Full-width action button. [isPrimary] false gives the quieter version used
/// for cancel and secondary choices.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isPrimary;
  final Widget? icon;
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isPrimary = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = isPrimary ? Colors.white : ConstantColors.ink;
    return IgnorePointer(
      ignoring: isLoading,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor:
              isPrimary ? ConstantColors.ink : ConstantColors.surface,
          foregroundColor: foreground,
          side:
              isPrimary
                  ? null
                  : const BorderSide(color: ConstantColors.hairline),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: foreground,
                  semanticsLabel: label,
                ),
              )
            else ...[
              if (icon != null) ...[icon!, SizedBox(width: 10.r)],
              Flexible(child: Text(label, textAlign: TextAlign.center)),
            ],
          ],
        ),
      ),
    );
  }
}
