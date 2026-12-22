import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/format_time.dart';

/// Chat bubble. My messages sit at the end side in ink, the other person's at
/// the start side in white. Only the last bubble of a group shows the time.
class BuildMessageCard extends StatelessWidget {
  final String message;
  final Timestamp time;
  final bool isMine;
  final bool endsGroup;
  const BuildMessageCard({
    super.key,
    required this.message,
    required this.time,
    required this.isMine,
    this.endsGroup = true,
  });

  @override
  Widget build(BuildContext context) {
    final round = Radius.circular(18.r);
    final tail = endsGroup ? Radius.circular(5.r) : round;
    return Align(
      alignment:
          isMine
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.76,
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: endsGroup ? 14.r : 4.r),
          child: Column(
            crossAxisAlignment:
                isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: isMine ? ConstantColors.ink : ConstantColors.surface,
                  border: Border.all(
                    color:
                        isMine ? ConstantColors.ink : ConstantColors.hairline,
                  ),
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: round,
                    topEnd: round,
                    bottomStart: isMine ? round : tail,
                    bottomEnd: isMine ? tail : round,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.r,
                    vertical: 9.r,
                  ),
                  child: Text(
                    message,
                    // Keeps punctuation right in Arabic and in Latin messages.
                    textDirection:
                        intl.Bidi.detectRtlDirectionality(message)
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                    style: ConstantStyles.text.copyWith(
                      color: isMine ? Colors.white : ConstantColors.ink,
                    ),
                  ),
                ),
              ),
              if (endsGroup)
                Padding(
                  padding: EdgeInsets.fromLTRB(4.r, 4.r, 4.r, 0),
                  child: Text(
                    FormatTime.formatClock(time),
                    style: ConstantStyles.caption,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
