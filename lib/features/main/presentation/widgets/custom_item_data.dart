import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class CustomItemData extends StatelessWidget {
  final Widget child;
  final Color? bgColor;
  final double? height;
  final String? imgBg;
  final double? borderRadius;
  const CustomItemData({
    super.key,
    required this.child,
    this.bgColor,
    this.borderRadius, this.height, this.imgBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.all(context.width * 0.018),
      decoration: BoxDecoration(
        color: bgColor ?? context.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius ?? 8),
        border: Border.all(color: context.colorScheme.outline),
        image: imgBg != null ? DecorationImage(image: AssetImage(imgBg!), fit: BoxFit.fill) : null
      ),
      child: child,
    );
  }
}
