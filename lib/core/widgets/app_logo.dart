import 'package:flutter/material.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/images/constant_images.dart';

/// The logo file has a white ground; multiplying lets it sit on the page tone.
class AppLogo extends StatelessWidget {
  final double height;
  const AppLogo({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      ConstantImages.logo,
      height: height,
      color: ConstantColors.background,
      colorBlendMode: BlendMode.multiply,
      filterQuality: FilterQuality.medium,
      semanticLabel: 'نبض',
    );
  }
}
