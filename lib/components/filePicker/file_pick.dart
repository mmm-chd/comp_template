import 'package:comp_template/components/custom_spacing.dart';
import 'package:comp_template/components/text/custom_text.dart';
import 'package:flutter/material.dart';

class FilePick extends StatelessWidget {
  final VoidCallback? onTap;
  final String supportedFormat;
  final String? mainFormat;
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;

  const FilePick({
    super.key,
    this.onTap,
    required this.supportedFormat,
    this.icon,
    this.iconColor,
    this.iconSize,
    this.mainFormat,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Colors.grey.shade300,
      ),
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon ?? Icons.upload_file,
                    size: iconSize ?? 55,
                    color: iconColor,
                  ),
                  const CustomSpacing(height: 14),
                  CustomText(
                    text: mainFormat ?? 'Click here to upload your file',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const CustomSpacing(height: 8),
                  CustomText(
                    text: supportedFormat,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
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
