import 'package:flutter/material.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';

/// Bar for pushed screens. The back arrow mirrors with the text direction.
class DefaultAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  /// Shown before the title, e.g. a small photo.
  final Widget? avatar;
  final Widget? actionWidget;
  final bool canBack;
  final void Function()? backFunction;

  const DefaultAppbar({
    super.key,
    required this.title,
    this.avatar,
    this.actionWidget,
    required this.canBack,
    this.backFunction,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 68,
      automaticallyImplyLeading: false,
      centerTitle: avatar == null,
      titleSpacing: avatar == null ? 16 : 4,
      leadingWidth: 64,
      leading:
          canBack
              ? Center(
                child: IconButton(
                  onPressed: backFunction,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  constraints: const BoxConstraints.tightFor(
                    width: 48,
                    height: 48,
                  ),
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: ConstantColors.ink,
                    size: 24,
                  ),
                ),
              )
              : null,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          if (avatar != null) avatar!,
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(title, style: ConstantStyles.title),
            ),
          ),
        ],
      ),
      actions: [
        if (actionWidget != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: actionWidget!,
          ),
      ],
    );
  }
}
