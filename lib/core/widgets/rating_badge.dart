import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Star and score, rounded to one decimal place. [isFramed] adds a pill edge.
class RatingBadge extends StatelessWidget {
  final String rating;
  final bool isFramed;
  const RatingBadge({super.key, required this.rating, this.isFramed = true});

  @override
  Widget build(BuildContext context) {
    final score = double.tryParse(rating)?.toStringAsFixed(1) ?? rating;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 17.r, color: ConstantColors.rating),
        SizedBox(width: 3.r),
        Text(
          score,
          style: ConstantStyles.label.copyWith(
            color: ConstantColors.ink,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
    return Semantics(
      label: 'التقييم $score',
      excludeSemantics: true,
      child:
          isFramed
              ? Container(
                padding: EdgeInsets.symmetric(horizontal: 9.r, vertical: 3.r),
                decoration: const ShapeDecoration(
                  color: ConstantColors.surface,
                  shape: StadiumBorder(
                    side: BorderSide(color: ConstantColors.hairline),
                  ),
                ),
                child: content,
              )
              : content,
    );
  }
}
