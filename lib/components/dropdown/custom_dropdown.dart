import 'package:flutter/material.dart';

class CustomDropdown<T> extends StatefulWidget {
  final T? value;
  final List<T> items;
  final String hint;
  final ValueChanged<T> onChanged;

  /// wajib untuk label
  final String Function(T) itemLabel;

  /// untuk compare id / object
  final bool Function(T a, T b)? compareFn;
  final bool useErrorIcon;

  /// Helper text (info text dibawah field)
  final String? helperText;

  /// Error text (error message dibawah field) - Manual
  final String? errorText;

  /// Custom style untuk helper text
  final TextStyle? helperStyle;

  /// Custom style untuk error text
  final TextStyle? errorStyle;

  /// Max lines untuk helper text
  final int? helperMaxLines;

  /// Max lines untuk error text
  final int? errorMaxLines;
  final Color? errorOutline;

  /// Validator function (Built-in validation seperti TextFormField)
  final String? Function(T?)? validator;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.itemLabel,
    required this.hint,
    this.value,
    this.compareFn,
    this.helperText,
    this.errorText,
    this.helperStyle,
    this.errorStyle,
    this.helperMaxLines,
    this.errorMaxLines,
    this.validator,
    this.errorOutline,
    this.useErrorIcon = false,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownMapState<T>();
}

class _CustomDropdownMapState<T> extends State<CustomDropdown<T>>
    with SingleTickerProviderStateMixin {
  static const double _itemHeight = 46;
  static const int _maxVisibleItems = 5;

  final ScrollController _scrollController = ScrollController();
  late AnimationController _controller;
  late Animation<Offset> _slide;

  bool isOpen = false;
  String? _validationError;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, -0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  bool _isSelected(T item) {
    if (widget.value == null) return false;
    if (widget.compareFn != null) {
      return widget.compareFn!(item, widget.value as T);
    }
    return item == widget.value;
  }

  double _popupHeight() {
    return widget.items.length > _maxVisibleItems
        ? _itemHeight * _maxVisibleItems
        : _itemHeight * widget.items.length + 18;
  }

  bool get _hasError {
    final errorMessage = _getCurrentError();
    return errorMessage != null && errorMessage.isNotEmpty;
  }

  String? _getCurrentError() {
    return widget.errorText ?? _validationError;
  }

  bool validate() {
    if (widget.validator != null) {
      setState(() {
        _validationError = widget.validator!(widget.value);
      });
      return _validationError == null;
    }
    return true;
  }

  void clearValidation() {
    setState(() {
      _validationError = null;
    });
  }

  Future<void> _openDropdown(BuildContext context) async {
    setState(() => isOpen = true);
    _controller.forward();

    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    final selected = await showDialog<T>(
      context: context,
      barrierColor: Colors.transparent,
      builder: (_) => GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Stack(
          children: [
            Positioned(
              left: offset.dx,
              top: offset.dy + size.height / 2,
              child: Material(
                color: Colors.transparent,
                child: SlideTransition(
                  position: _slide,
                  child: Container(
                    width: size.width,
                    height: _popupHeight(),
                    decoration: _popupDecoration(),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Scrollbar(
                        controller: _scrollController,
                        thumbVisibility: widget.items.length > _maxVisibleItems,
                        thickness: 3,
                        radius: const Radius.circular(8),
                        child: ListView(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(6),
                          children: widget.items.map(_buildItem).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    _controller.reverse();
    setState(() => isOpen = false);

    if (selected != null) {
      clearValidation();
      widget.onChanged(selected);
    }
  }

  Widget _buildItem(T item) {
    final selected = _isSelected(item);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => Navigator.pop(context, item),
          splashColor: selected
              ? Colors.blue.withValues(alpha: 0.2)
              : Colors.grey.withValues(alpha: 0.2),
          highlightColor: selected
              ? Colors.blue.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.1),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: selected
                  ? Colors.blue.withValues(alpha: 0.1)
                  : Colors.transparent,
            ),
            child: Container(
              height: _itemHeight,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.itemLabel(item),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: selected ? Colors.blue : Colors.black87,
                      ),
                    ),
                  ),
                  if (selected)
                    const Icon(Icons.check, size: 20, color: Colors.blue),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _popupDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
      ],
    );
  }

  BoxDecoration _triggerDecoration() {
    return BoxDecoration(
      color: Colors.white,
      border: Border.all(
        color: _hasError
            ? widget.errorOutline ?? Colors.red
            : isOpen
            ? Colors.blue
            : Colors.grey.shade300,
        width: _hasError ? 1.5 : 1.0,
      ),
      borderRadius: BorderRadius.circular(16),
    );
  }

  Widget _buildHelperOrErrorText() {
    final errorMessage = _getCurrentError();

    // Priority: Error text > Helper text
    if (errorMessage != null && errorMessage.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 14, right: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.useErrorIcon
                ? Padding(
                    padding: const EdgeInsets.only(top: 2, right: 6),
                    child: Icon(
                      Icons.error_outline,
                      size: 14,
                      color: widget.errorStyle?.color ?? Colors.red,
                    ),
                  )
                : SizedBox.shrink(),
            Expanded(
              child: Text(
                errorMessage,
                maxLines: widget.errorMaxLines ?? 2,
                overflow: TextOverflow.ellipsis,
                style:
                    widget.errorStyle ??
                    const TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      height: 1.4,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    if (widget.helperText != null && widget.helperText!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 14, right: 14),
        child: Text(
          widget.helperText!,
          maxLines: widget.helperMaxLines ?? 2,
          overflow: TextOverflow.ellipsis,
          style:
              widget.helperStyle ??
              TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.4),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openDropdown(context),
          child: Container(
            decoration: _triggerDecoration(),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.value == null
                        ? widget.hint
                        : widget.itemLabel(widget.value as T),
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.value == null
                          ? Colors.grey.shade600
                          : Colors.black87,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: isOpen ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    Icons.arrow_drop_down,
                    color: _hasError
                        ? widget.errorOutline ?? Colors.red
                        : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildHelperOrErrorText(),
      ],
    );
  }
}
