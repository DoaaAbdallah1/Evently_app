import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EventDateTimeFields extends StatelessWidget {
  final TextEditingController dateController;
  final TextEditingController timeController;

  final VoidCallback onDateTap;
  final VoidCallback onTimeTap;

  final String? Function(String?) validator;

  const EventDateTimeFields({
    super.key,
    required this.dateController,
    required this.timeController,
    required this.onDateTap,
    required this.onTimeTap,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildDateTimeRow(
          context: context,
          title: context.l10n.eventDate,
          hint: context.l10n.chooseDate,
          controller: dateController,
          icon: Iconsax.calendar_1,
          onTap: onDateTap,
        ),

         SizedBox(height: context.height * 0.03),

        _buildDateTimeRow(
          context: context,
          title: context.l10n.eventTime,
          hint: context.l10n.chooseTime,
          controller: timeController,
          icon: Iconsax.clock,
          onTap: onTimeTap,
        ),
      ],
    );
  }
Widget _buildDateTimeRow({
  required BuildContext context,
  required String title,
  required String hint,
  required TextEditingController controller,
  required IconData icon,
  required VoidCallback onTap,
}) {
  final colorScheme = context.colorScheme;
  final textTheme = context.textTheme;

  return ValueListenableBuilder(
    valueListenable: controller,
    builder: (context, value, child) {
      return FormField(
        initialValue: value.text,
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        builder: (field) {
          if (field.value != value.text) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (field.mounted) {
                field.didChange(value.text);
              }
            });
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    color: colorScheme.primary,
                  ),

                  SizedBox(width: context.width * 0.02),

                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.titleMedium,
                    ),
                  ),

                  InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 4,
                      ),
                      child: Text(
                        value.text.isEmpty ? hint : value.text,
                        style: textTheme.bodyMedium?.copyWith(
                          color: value.text.isEmpty
                              ? colorScheme.primary
                              : colorScheme.onSurface,
                          decoration: TextDecoration.underline,
                          decorationColor: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              if (field.hasError) ...[
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 34),
                  child: Text(
                    field.errorText!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      );
    },
  );
}
}