import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_field_label.dart';
import 'package:flutter/material.dart';

class EventDetailsFields extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;

  final FocusNode titleFocusNode;
  final FocusNode descriptionFocusNode;

  final String? Function(String?) validator;

  const EventDetailsFields({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.titleFocusNode,
    required this.descriptionFocusNode,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ==================== Title ====================

        EventFieldLabel(
          text: context.l10n.title,
        ),

         SizedBox(height: context.height*0.008, ),

        CustomTextFormField(
            fillColor: context.colorScheme.secondary,
          controller: titleController,
          focusNode: titleFocusNode,
          hintText: context.l10n.eventTitle,
          
          textInputAction: TextInputAction.next,
          validator: validator,
          onFieldSubmitted: (_) {
            descriptionFocusNode.requestFocus();
          },
        ),

         SizedBox(height: context.height*0.03),

        // ==================== Description ====================

        EventFieldLabel(
          text: context.l10n.description,
        ),

         SizedBox(height: context.height*0.008),

        CustomTextFormField(
            fillColor: context.colorScheme.secondary,
          controller: descriptionController,
          focusNode: descriptionFocusNode,
          hintText: context.l10n.eventDescription,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          minLines: 3,
          maxLines: 5,
          validator: validator,
        ),
      ],
    );
  }
}