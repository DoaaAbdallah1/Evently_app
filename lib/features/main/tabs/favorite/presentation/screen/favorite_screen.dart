import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/features/main/presentation/widgets/custom_event_widget.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: context.height * 0.02,
      children: [
        CustomTextFormField(
          controller: _searchController,
          filled: true,
          fillColor: context.colorScheme.secondary,
          hintText: context.l10n.searchHint,
          hintStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSecondary,
          ),
          suffixIcon: Icon(
            Iconsax.search_normal,
            color: context.colorScheme.primary,
          ),
          textInputAction: TextInputAction.search,
          onChanged: (value) {
            setState(() {});
          },
        ),

        Expanded(
          child: ListView.separated(
            itemCount: 10,
            separatorBuilder: (context, index) =>
                SizedBox(height: context.height * 0.02),
            itemBuilder: (context, index) {
              return CustomEventWidget();
            },
          ),
        ),
      ],
    );
  }
}
