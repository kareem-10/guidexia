import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatInput extends StatefulWidget {
  final bool isSending;
  final ValueChanged<String> onSend;

  const ChatInput({super.key, required this.isSending, required this.onSend});

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void _send() {
    if (widget.isSending) return;

    final message = _controller.text.trim();
    if (message.isEmpty) return;

    widget.onSend(message);
    _controller.clear();

    // Keep the keyboard open for the next message.
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 10.h),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.2)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.fromLTRB(17.w, 10.h, 10.w, 10.h),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(
                color: colors.outlineVariant.withValues(alpha: 0.65),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(alpha: 0.12),
                  blurRadius: 22,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,

                    // Do not disable the field while the AI is responding.
                    enabled: true,

                    minLines: 1,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.newline,
                    scrollPadding: EdgeInsets.only(bottom: 120.h, top: 20.h),
                    decoration: InputDecoration(
                      filled: false,
                      fillColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      hintText: 'Ask me anything about travel...',
                      hintStyle: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant.withValues(alpha: 0.75),
                        fontSize: 13.sp,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                      height: 1.45,
                    ),
                  ),
                ),

                SizedBox(width: 10.w),

                Container(
                  width: 54.w,
                  height: 54.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: widget.isSending
                          ? [
                              colors.surfaceContainerHighest,
                              colors.surfaceContainerHighest,
                            ]
                          : [colors.primary, colors.tertiary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: widget.isSending
                        ? []
                        : [
                            BoxShadow(
                              color: colors.primary.withValues(alpha: 0.25),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  child: IconButton(
                    onPressed: widget.isSending ? null : _send,
                    padding: EdgeInsets.zero,
                    icon: widget.isSending
                        ? SizedBox(
                            width: 21.w,
                            height: 21.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: colors.onSurfaceVariant,
                            ),
                          )
                        : Icon(
                            Icons.arrow_upward_rounded,
                            size: 29.sp,
                            color: colors.onPrimary,
                          ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 13.h),

          Text(
            'Guidexia AI can make mistakes. Verify important travel details.',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant.withValues(alpha: 0.85),
              fontSize: 9.5.sp,
              letterSpacing: 0.15,
            ),
          ),

          SizedBox(height: 3.h),
        ],
      ),
    );
  }
}
