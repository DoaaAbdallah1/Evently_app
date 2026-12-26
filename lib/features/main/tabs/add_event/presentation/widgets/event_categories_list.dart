import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/features/main/data/models/event_category_model.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_category_item.dart';
import 'package:flutter/material.dart';

class EventCategoriesList extends StatelessWidget {
  final List<EventCategoryModel> categories;
  final int selectedCategoryId;
  final ValueChanged<EventCategoryModel> onCategorySelected;

  const EventCategoriesList({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int index = 0;
              index < categories.length;
              index++) ...[
            EventCategoryItem(
              key: ValueKey(categories[index].id),
              category: categories[index],
              isSelected:
                  selectedCategoryId ==
                  categories[index].id,
              onSelected: onCategorySelected,
            ),
            if (index != categories.length - 1)
               SizedBox(width: context.width * 0.03),
          ],
        ],
      ),
    );
  }
}