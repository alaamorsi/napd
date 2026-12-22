import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// One slide of the home card: the message beside a doctor, who
/// stands in front of a tonal arch.
class BuildAdSlide extends StatelessWidget {
  final String text;
  final String image;
  const BuildAdSlide({super.key, required this.text, required this.image});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Tonal arch that lifts the white coat off the card.
        PositionedDirectional(
          end: 4.r,
          bottom: 0,
          width: 146.r,
          height: 132.r,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ConstantColors.inkSoft,
              borderRadius: BorderRadius.vertical(top: Radius.circular(73.r)),
            ),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.r, 20.r, 4.r, 34.r),
                // Very large text shrinks to fit instead of being cut off.
                child: LayoutBuilder(
                  builder:
                      (context, constraints) => FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.topStart,
                        child: SizedBox(
                          width: constraints.maxWidth,
                          child: Text(
                            text,
                            style: ConstantStyles.title.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(top: 12.r, end: 8.r),
              child: SizedBox(
                width: 136.r,
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  filterQuality: FilterQuality.medium,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
