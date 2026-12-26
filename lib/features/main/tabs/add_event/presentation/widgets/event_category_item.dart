import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/features/main/data/models/event_category_model.dart';
import 'package:flutter/material.dart';

class EventCategoryItem extends StatelessWidget {
  final EventCategoryModel category;
  final bool isSelected;
  final ValueChanged<EventCategoryModel> onSelected;

  const EventCategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    final languageCode =
        Localizations.localeOf(context).languageCode;

    final categoryName = languageCode == 'ar'
        ? category.nameAr
        : category.nameEn;

    final foregroundColor = isSelected
        ? colorScheme.onPrimary
        : colorScheme.onSurface;

    return ChoiceChip(
      selected: isSelected,
      showCheckmark: false,
      onSelected: (_) => onSelected(category),
      avatar: Icon(
        category.icon,
        
        color: foregroundColor,
      ),
      label: Text(
        categoryName,
        style: context.textTheme.bodyMedium?.copyWith(
          color: foregroundColor,
        
        ),
      ),
      labelPadding: const EdgeInsetsDirectional.only(
        start: 4,
        end: 4,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      backgroundColor: colorScheme.secondary,
      selectedColor: colorScheme.primary,
      
      disabledColor: Colors.transparent,
      side: BorderSide(
        color:isSelected?Colors.transparent: colorScheme.outline,
        width: 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}