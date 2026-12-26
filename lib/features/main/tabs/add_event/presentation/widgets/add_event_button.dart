import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class AddEventButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const AddEventButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: isLoading ? null : onPressed,
      child: Text(context.l10n.addEvent),
    );
  }
}
