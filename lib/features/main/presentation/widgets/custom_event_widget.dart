import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'custom_item_data.dart';

class CustomEventWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.2,
      padding: EdgeInsets.symmetric(
        horizontal: context.width * 0.02,
        vertical: context.height * 0.01,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.secondary,
        image: DecorationImage(
          image: AssetImage(
            context.isDarkMode
                ? AppAssets.birthdayImgDark
                : AppAssets.birthdayImg,
          ),
          fit: .contain,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colorScheme.outline),
      ),

      child: Column(
        crossAxisAlignment: .start,
        mainAxisAlignment: .spaceBetween,
        children: [
          CustomItemData(
            child: Text(
              "21 Jan",
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colorScheme.primary,
              ),
            ),
          ),
          CustomItemData(
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    "This is a Birthday Party .  gtgrt  tr  trhth  rt rth hr rrhrth",
                    style: context.textTheme.titleSmall!.copyWith(
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                ),
                
                 Icon(
                  Iconsax.heart,
                  color: context.colorScheme.primary,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
