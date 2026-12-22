
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/features/main/data/models/event_categories.dart';
import 'package:evently_app/features/main/tabs/home/presentation/widgets/header.dart';
import 'package:evently_app/features/main/tabs/home/presentation/widgets/latest_categories.dart';
import 'package:evently_app/features/main/presentation/widgets/custom_event_widget.dart';
import 'package:flutter/material.dart';

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: EventCategories.categories.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.height * 0.02,
        children: [
          const Header(),

          const LatestCategories(),

          Expanded(
            child: TabBarView(
              children: EventCategories.categories.map((category) {
                return ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: 10,
                  separatorBuilder: (context, index) {
                    return SizedBox(height: context.height * 0.02);
                  },
                  itemBuilder: (context, index) {
                    return const CustomEventWidget();
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
