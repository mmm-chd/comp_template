import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomIconbuttonCircle extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData? icon;
  final Color? iconColor, splashColor;
  final double splashRadius, iconSize;
  final BoxFit boxFit;
  final double? iconWidth, iconHeight;
  final FontWeight? iconWeight;
  final String assetPath;
  final String? tooltip;
  final bool isCustom, useSvg;

  const CustomIconbuttonCircle({
    super.key,
    required this.onPressed,
    this.icon,
    this.iconColor,
    this.splashColor,
    this.splashRadius = 22.5,
    this.iconSize = 26,
    this.tooltip,
    this.isCustom = false,
    this.useSvg = false,
    this.assetPath = "",
    this.boxFit = BoxFit.cover,
    this.iconWidth,
    this.iconHeight,
    this.iconWeight,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(shape: CircleBorder()),
      tooltip: tooltip,
      iconSize: iconSize,
      icon: isCustom
          ? useSvg
                ? SvgPicture.asset(
                    assetPath,
                    fit: boxFit,
                    width: iconWidth,
                    height: iconHeight,
                  )
                : Image.asset(
                    assetPath,
                    fit: boxFit,
                    width: iconWidth,
                    height: iconHeight,
                  )
          : Icon(
              icon,
              color: iconColor,
              fontWeight: iconWeight,
              size: iconSize,
            ),
      splashColor: splashColor,
      splashRadius: splashRadius,
    );
  }
}
