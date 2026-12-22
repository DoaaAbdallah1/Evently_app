import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class CustomItemData extends StatelessWidget {
  final Widget child;
  final Color? bgColor;
  final double? borderRadius;
  const CustomItemData({super.key, required this.child, this.bgColor, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.width * 0.018),
      decoration: BoxDecoration(
        color: bgColor ?? context.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius?? 8),
        border: Border.all(color: context.colorScheme.outline),
      ),
      child: child,
    );
  }
}
