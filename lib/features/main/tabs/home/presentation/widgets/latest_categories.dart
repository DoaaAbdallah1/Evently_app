
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/features/main/data/models/event_categories.dart';
import 'package:evently_app/features/main/presentation/widgets/custom_item_data.dart';
import 'package:flutter/material.dart';

class LatestCategories extends StatelessWidget {
  const LatestCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = EventCategories.categories;
    final languageCode = Localizations.localeOf(context).languageCode;
    final colorScheme = Theme.of(context).colorScheme;

    final tabController = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: tabController,
      builder: (context, child) {
        final selectedIndex = tabController.index;

        return TabBar(
          controller: tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          padding: .zero,
          indicatorPadding: .zero,
          labelPadding:  EdgeInsets.symmetric(horizontal: context.width*0.01),
          tabs: List.generate(categories.length, (index) {
            final category = categories[index];
            final isSelected = selectedIndex == index;

            return Tab(
              
              child: CustomItemData(
                borderRadius: 16,
                bgColor: isSelected
                    ? colorScheme.primary
                    : colorScheme.secondary,
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: context.width*0.01,),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        category.icon,
                        
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurface,
                      ),
                       SizedBox(width: context.width*0.02),
                      Text(
                        category.getName(languageCode),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: isSelected
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurface,
                            
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
