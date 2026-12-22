import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';

class BuildSpecialtyField extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const BuildSpecialtyField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Saved with the doctor, so the spelling must stay as it is.
  static const List<String> specialties = [
    "القلب",
    "العيون",
    "الاسنان",
    "الاطفال",
    "الباطنة",
    "الجلدية",
    "النساء والتوليد",
    "العظام",
    "الاعصاب",
    "المخ والاعصاب",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'التخصص',
          style: ConstantStyles.label.copyWith(color: ConstantColors.ink),
        ),
        SizedBox(height: 8.r),
        DropdownButtonFormField2<String>(
          value: value,
          isExpanded: true,
          alignment: AlignmentDirectional.centerStart,
          style: ConstantStyles.text,
          iconStyleData: const IconStyleData(
            icon: Icon(Icons.keyboard_arrow_down_rounded),
            iconEnabledColor: ConstantColors.link,
          ),
          buttonStyleData: const ButtonStyleData(height: 26),
          decoration: InputDecoration(
            contentPadding: EdgeInsetsDirectional.fromSTEB(0, 14.r, 14.r, 14.r),
          ),
          hint: const Text("اختر التخصص"),
          items: [
            for (final specialty in specialties)
              DropdownMenuItem<String>(
                value: specialty,
                child: Text(specialty),
              ),
          ],
          onChanged: (String? newValue) => onChanged(newValue!),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 300.r,
            elevation: 2,
            offset: const Offset(0, -8),
            decoration: BoxDecoration(
              borderRadius: ConstantDimens.circular(
                ConstantDimens.radiusMedium,
              ),
              color: ConstantColors.surface,
              border: Border.all(color: ConstantColors.hairline),
            ),
          ),
        ),
      ],
    );
  }
}
