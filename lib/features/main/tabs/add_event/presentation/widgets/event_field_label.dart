import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class EventFieldLabel extends StatelessWidget {
  final String text;

  const EventFieldLabel({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }
}