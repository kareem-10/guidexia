import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchBarWidget extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String> onChanged;
  final String? hintText;
  final VoidCallback? onSubmitted;

  const SearchBarWidget({
    super.key,
    this.controller,
    required this.onChanged,
    this.hintText,
    this.onSubmitted,
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late final TextEditingController _controller;
  late final bool _ownsController;

  final FocusNode _focusNode = FocusNode();

  bool _hasText = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    _ownsController = widget.controller == null;
    _controller = widget.controller ?? TextEditingController();

    _hasText = _controller.text.isNotEmpty;

    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;

    if (_hasText != hasText && mounted) {
      setState(() => _hasText = hasText);
    }
  }

  void _onFocusChanged() {
    if (mounted) {
      setState(() => _isFocused = _focusNode.hasFocus);
    }
  }

  void _clearSearch() {
    _controller.clear();
    widget.onChanged('');
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);

    _focusNode.dispose();

    if (_ownsController) {
      _controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      height: 53.h,
      padding: EdgeInsets.symmetric(horizontal: 9.w),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(
          color: _isFocused
              ? scheme.primary.withValues(alpha: 0.65)
              : scheme.outlineVariant.withValues(alpha: 0.35),
          width: _isFocused ? 1.2 : 0.8,
        ),
      ),
      child: Row(
        children: [
          // Search Icon
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: _isFocused ? 0.17 : 0.10),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.search_rounded,
              color: scheme.primary,
              size: 21.sp,
            ),
          ),

          SizedBox(width: 10.w),

          // Search Input
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              onSubmitted: (_) => widget.onSubmitted?.call(),
              cursorColor: scheme.primary,
              textInputAction: TextInputAction.search,
              style: TextStyle(
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
                letterSpacing: 0.1,
              ),
              decoration: InputDecoration(
                filled: false,
                fillColor: Colors.transparent,
                hoverColor: Colors.transparent,
                hintText: widget.hintText ?? 'Search destinations...',
                hintStyle: TextStyle(
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.8),
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w400,
                ),
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

          // Clear Button
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: _hasText
                ? GestureDetector(
                    key: const ValueKey('clear'),
                    onTap: _clearSearch,
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      width: 32.w,
                      height: 38.h,
                      child: Center(
                        child: Container(
                          width: 23.w,
                          height: 23.w,
                          decoration: BoxDecoration(
                            color: scheme.onSurfaceVariant.withValues(
                              alpha: 0.09,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            size: 14.sp,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  )
                : SizedBox(key: const ValueKey('empty'), width: 8.w),
          ),
        ],
      ),
    );
  }
}
