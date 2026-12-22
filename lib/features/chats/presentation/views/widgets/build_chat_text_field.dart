import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/utls/app_motion.dart';
import 'package:nabd/features/chats/presentation/view_models/cubit.dart';

/// Message composer. The send button wakes up once there is text to send.
class BuildChatTextField extends StatefulWidget {
  final String receiverId;
  final String name;
  final int imageUrl;
  const BuildChatTextField({
    super.key,
    required this.receiverId,
    required this.name,
    required this.imageUrl,
  });

  @override
  State<BuildChatTextField> createState() => _BuildChatTextFieldState();
}

class _BuildChatTextFieldState extends State<BuildChatTextField> {
  bool isTyping = false;
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final chatCubit = ChatCubit.of(context);
    final isReduced = AppMotion.isReduced(context);
    String message = messageController.text.trim();
    messageController.clear();
    setState(() {
      isTyping = false;
    });
    await chatCubit.sendMessage(
      widget.receiverId,
      message,
      widget.name,
      widget.imageUrl,
    );

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => AppMotion.scrollToEnd(
        chatCubit.scrollController,
        300,
        isReduced: isReduced,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.r, 6.r, 16.r, 12.r),
        child: Container(
          constraints: BoxConstraints(maxHeight: 140.r),
          padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 4, 4),
          decoration: BoxDecoration(
            color: ConstantColors.surface,
            border: Border.all(color: ConstantColors.hairline),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextFormField(
                  onChanged: (String value) {
                    setState(() {
                      isTyping = value.trim().isNotEmpty;
                    });
                  },
                  controller: messageController,
                  autocorrect: true,
                  textInputAction: TextInputAction.newline,
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  minLines: 1,
                  style: ConstantStyles.text,
                  decoration: InputDecoration(
                    hintText: 'اكتب رسالتك هنا',
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12.r),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: isTyping ? _send : null,
                tooltip: 'إرسال',
                style: IconButton.styleFrom(
                  fixedSize: const Size.square(48),
                  backgroundColor: ConstantColors.ink,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: ConstantColors.secondaryColor,
                  disabledForegroundColor: ConstantColors.link,
                ),
                icon: const Icon(Icons.arrow_upward_rounded, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
