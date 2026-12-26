import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/features/main/data/models/event_category_model.dart';
import 'package:evently_app/features/main/presentation/widgets/custom_item_data.dart';
import 'package:flutter/material.dart';

class EventCategoryImage extends StatelessWidget {
  final EventCategoryModel category;

  const EventCategoryImage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Select the image based on the current theme.
    final imagePath = isDarkMode
        ? category.darkImage ?? category.lightImage
        : category.lightImage ?? category.darkImage;

    return CustomItemData(
      imgBg: imagePath,
      height: context.height * 0.26,
      borderRadius: 16,
      child: const SizedBox.shrink(),
    );
  }
}
