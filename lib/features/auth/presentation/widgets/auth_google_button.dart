
import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class AuthGoogleButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;

  const AuthGoogleButton({
    super.key,
    required this.onPressed,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: context.width * 0.03,
        children: [
          Image.asset(
            AppAssets.googleIcon,
            width: 24,
            height: 24,
          ),
          Text(title),
        ],
      ),
    );
  }
}
