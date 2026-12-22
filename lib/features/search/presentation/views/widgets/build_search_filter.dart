import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';
import 'package:nabd/features/search/presentation/view_model/cubit.dart';
import 'package:nabd/features/search/presentation/view_model/states.dart';

class BuildSearchFilter extends StatelessWidget {
  const BuildSearchFilter({super.key});

  /// Filter keys in the same order as [SearchCubit.filters].
  static const List<String> _keys = ['rating', 'specialty', 'default'];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchCubit, SearchStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = SearchCubit.of(context);
        return AppDialog(
          title: 'البحث بواسطة',
          actions: [
            AppButton(label: 'تأكيد', onPressed: () => Navigator.pop(context)),
            AppButton(
              label: 'إلغاء',
              isPrimary: false,
              onPressed: () => Navigator.pop(context),
            ),
          ],
          child: Column(
            spacing: 8.r,
            children: [
              for (var i = 0; i < _keys.length; i++)
                _FilterOption(
                  label: cubit.filters[i],
                  isSelected: cubit.selectedFilter == _keys[i],
                  onTap: () => cubit.changeSelectedFilter(_keys[i], i),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        inMutuallyExclusiveGroup: true,
        checked: isSelected,
        child: Material(
          color:
              isSelected ? ConstantColors.secondaryColor : Colors.transparent,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: ConstantDimens.circular(ConstantDimens.radiusMedium),
            side: BorderSide(
              color:
                  isSelected
                      ? ConstantColors.primaryColor
                      : ConstantColors.hairline,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 14.r),
              child: Row(
                children: [
                  Expanded(child: Text(label, style: ConstantStyles.subtitle)),
                  Icon(
                    isSelected
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    size: 22.r,
                    color:
                        isSelected ? ConstantColors.link : ConstantColors.muted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
