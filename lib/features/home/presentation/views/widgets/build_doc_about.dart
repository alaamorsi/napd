import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// The doctor's bio. Long text starts folded behind a "more" button.
class BuildDocAbout extends StatefulWidget {
  final String about;
  const BuildDocAbout({super.key, required this.about});

  @override
  State<BuildDocAbout> createState() => _BuildDocAboutState();
}

class _BuildDocAboutState extends State<BuildDocAbout> {
  static const int _foldedLines = 3;
  bool isExpanded = false;

  bool _overflows(BuildContext context, double width) {
    final painter = TextPainter(
      text: TextSpan(text: widget.about, style: ConstantStyles.text),
      maxLines: _foldedLines,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: width);
    final overflows = painter.didExceedMaxLines;
    painter.dispose();
    return overflows;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('معلومات عن الطبيب', style: ConstantStyles.title),
        SizedBox(height: 8.r),
        LayoutBuilder(
          builder:
              (context, constraints) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.about,
                    style: ConstantStyles.text,
                    maxLines: isExpanded ? null : _foldedLines,
                    overflow: isExpanded ? null : TextOverflow.ellipsis,
                  ),
                  if (_overflows(context, constraints.maxWidth))
                    TextButton(
                      onPressed: () => setState(() => isExpanded = !isExpanded),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        alignment: AlignmentDirectional.centerStart,
                      ),
                      child: Text(isExpanded ? 'أقل' : 'المزيد'),
                    ),
                ],
              ),
        ),
      ],
    );
  }
}
