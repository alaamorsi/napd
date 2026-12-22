import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/images/constant_images.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/widgets/pulse_line.dart';

/// The three doctors standing together, with the heartbeat line behind them.
class BuildWelcomePanel extends StatelessWidget {
  const BuildWelcomePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 220.r),
      child: ClipRRect(
        borderRadius: ConstantDimens.circular(ConstantDimens.radiusLarge),
        child: ColoredBox(
          color: ConstantColors.secondaryColor,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 20.r,
                height: 90.r,
                child: const PulseLine(color: ConstantColors.primaryColor),
              ),
              _doctor(ConstantImages.ad1, x: -1.15, width: 0.54, height: 0.80),
              _doctor(ConstantImages.ad3, x: 1.9, width: 0.78, height: 0.70),
              _doctor(ConstantImages.ad2, x: -0.05, width: 0.60, height: 0.84),
            ],
          ),
        ),
      ),
    );
  }

  Widget _doctor(
    String image, {
    required double x,
    required double width,
    required double height,
  }) {
    return Positioned.fill(
      child: FractionallySizedBox(
        alignment: Alignment(x, 1),
        heightFactor: height,
        widthFactor: width,
        child: Image.asset(
          image,
          fit: BoxFit.contain,
          alignment: Alignment.bottomCenter,
          filterQuality: FilterQuality.medium,
          excludeFromSemantics: true,
        ),
      ),
    );
  }
}
