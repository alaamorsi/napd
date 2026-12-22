import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/app_motion.dart';

class BuildBottomNav extends StatelessWidget {
  final List<String> labels;
  final List<Widget> icons;
  final int currentIndex;
  final ValueChanged<int> onTap;
  const BuildBottomNav({
    super.key,
    required this.labels,
    required this.icons,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ConstantColors.surface,
      shape: const Border(top: BorderSide(color: ConstantColors.hairline)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 8.r),
          child: Row(
            children: [
              for (var i = 0; i < labels.length; i++)
                Expanded(
                  child: _NavItem(
                    label: labels[i],
                    icon: icons[i],
                    isSelected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final Widget icon;
  final bool isSelected;
  final VoidCallback onTap;
  const _NavItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        selected: isSelected,
        button: true,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: AppMotion.of(context, 180),
                  curve: Curves.easeOut,
                  padding: EdgeInsets.symmetric(
                    horizontal: isSelected ? 18.r : 10.r,
                    vertical: 4.r,
                  ),
                  decoration: ShapeDecoration(
                    shape: const StadiumBorder(),
                    color:
                        isSelected
                            ? ConstantColors.ink
                            : ConstantColors.ink.withValues(alpha: 0),
                  ),
                  child: IconTheme.merge(
                    data: IconThemeData(
                      color: isSelected ? Colors.white : ConstantColors.muted,
                    ),
                    child: icon,
                  ),
                ),
                SizedBox(height: 3.r),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: ConstantStyles.caption.copyWith(
                      color:
                          isSelected
                              ? ConstantColors.ink
                              : ConstantColors.muted,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
