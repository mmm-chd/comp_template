import 'package:comp_template/components/buttons/custom_button.dart';
import 'package:comp_template/components/custom_spacing.dart';
import 'package:comp_template/components/text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomsheetfix {
  static void show(
    BuildContext context, {
    String? title,
    required List<Widget> children,
    VoidCallback? onPressed,
    required VoidCallback onDismissed,
    VoidCallback? onReset,
    String? primaryButtonText,
    secondaryButtonText,
    Color? sBorderColor,
    sForegroundColor,
    sBackgroundColor,
    Color? pForegroundColor,
    pBackgroundColor,
    double? initialChildSize,
    bool? hideHeader,
  }) {
    final screen = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          top: false,
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: initialChildSize ?? 0.69,
            minChildSize: 0.0,
            maxChildSize: 1,
            builder: (context, scrollController) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                child: Column(
                  children: [
                    Container(
                      width: screen.width / 6,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    const CustomSpacing(height: 12),
                    hideHeader != null && hideHeader == true
                        ? const SizedBox.shrink()
                        : Column(
                            children: [
                              CustomText(
                                text: title ?? '',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 22,
                                ),
                              ),
                            ],
                          ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Divider(height: 1, color: Colors.grey.shade300),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: children,
                        ),
                      ),
                    ),

                    // === FIXED BUTTONS AT BOTTOM ===
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(0, 12, 0, 18),
                        decoration: BoxDecoration(color: Colors.white),
                        child: onPressed != null
                            ? onReset != null
                                  ? _buildTwoButtons(
                                      context,
                                      onPressed,
                                      onReset,
                                      primaryButtonText,
                                      secondaryButtonText,
                                      sBorderColor,
                                      sForegroundColor,
                                      sBackgroundColor,
                                      pForegroundColor,
                                      pBackgroundColor,
                                    )
                                  : _buildOneButton(
                                      context,
                                      onPressed,
                                      primaryButtonText,
                                      pForegroundColor,
                                      pBackgroundColor,
                                    )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    ).then((value) {
      // Only call onDismissed if user dismissed without pressing button
      if (value != true) {
        onDismissed();
      }
    });
  }

  // Build layout with TWO buttons
  static Widget _buildTwoButtons(
    BuildContext context,
    VoidCallback onPressed,
    VoidCallback onReset,
    String? primaryButtonText,
    secondaryButtonText,
    Color? sBorderColor,
    sForegroundColor,
    sBackgroundColor,
    Color? pForegroundColor,
    pBackgroundColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: CustomButton(
            text: secondaryButtonText ?? 'Reset',
            backgroundColor: sBackgroundColor ?? Colors.white,
            shape: ContinuousRectangleBorder(
              borderRadius: BorderRadius.circular(36.0),
              side: BorderSide(color: sBorderColor ?? Colors.blue),
            ),
            foregroundColor: sForegroundColor ?? Colors.blue,
            onPressed: () {
              onReset();
              Get.back(result: false);
            },
          ),
        ),
        const CustomSpacing(width: 16),
        Expanded(
          child: CustomButton(
            text: primaryButtonText ?? 'Apply',
            backgroundColor: pBackgroundColor ?? Colors.blue,
            foregroundColor: pForegroundColor ?? Colors.white,
            onPressed: () {
              onPressed();
              Get.back(result: true);
            },
          ),
        ),
      ],
    );
  }

  // Build layout with ONE button
  static Widget _buildOneButton(
    BuildContext context,
    VoidCallback onPressed,
    String? primaryButtonText,
    Color? pForegroundColor,
    pBackgroundColor,
  ) {
    return CustomButton(
      text: primaryButtonText ?? 'Apply',
      backgroundColor: pBackgroundColor ?? Colors.amber,
      foregroundColor: pForegroundColor ?? Colors.white,
      onPressed: () {
        onPressed();
        Get.back(result: true);
      },
    );
  }
}
