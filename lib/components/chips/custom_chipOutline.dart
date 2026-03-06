import 'package:comp_template/components/text/custom_text.dart';
import 'package:flutter/material.dart';

class CustomChipoutline extends StatelessWidget {
  final bool selected, useOnlyRadius;
  final String label;
  final Color? selectedColor,
      defaultColor,
      shadowColor,
      borderColor,
      defaultBorderColor;
  final VoidCallback onTap;
  final double borderRadius,
      topLeft,
      topRight,
      bottomLeft,
      bottomRight,
      height,
      width,
      borderWidth;

  const CustomChipoutline({
    super.key,
    required this.selected,
    required this.label,
    required this.onTap,
    this.selectedColor,
    this.defaultColor,
    this.shadowColor,
    this.borderRadius = 20,
    this.borderColor,
    this.useOnlyRadius = false,
    this.topLeft = 0,
    this.topRight = 0,
    this.bottomLeft = 0,
    this.bottomRight = 0,
    this.height = 12,
    this.width = 14,
    this.defaultBorderColor,
    this.borderWidth = 1,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: width, vertical: height),
        decoration: BoxDecoration(
          color: selected
              ? (selectedColor ?? Colors.blue.withValues(alpha: 0.1))
              : (defaultColor ?? Colors.grey.shade200),
          borderRadius: useOnlyRadius
              ? BorderRadius.only(
                  topLeft: Radius.circular(topRight),
                  topRight: Radius.circular(topLeft),
                  bottomLeft: Radius.circular(bottomRight),
                  bottomRight: Radius.circular(bottomLeft),
                )
              : BorderRadius.circular(borderRadius),
          border: Border.all(
            color: selected
                ? (borderColor ?? Colors.blue)
                : (defaultBorderColor ?? Colors.grey.shade200),
            width: borderWidth,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: selected ? Colors.blue : Colors.black87,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            fontSize: 14,
          ),
          child: CustomText(text: label),
        ),
      ),
    );
  }
}
