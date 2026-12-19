import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      // Handle password reset.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.forgotPasswordTitle),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: OutlinedButton(
            onPressed: () => Navigator.maybePop(context),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Icon(Iconsax.arrow_left_2),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.width * 0.05),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: context.height * 0.03,
              children: [
                // CustomTextFormField(
                //   controller: emailController,
                //   fillColor: context.colorScheme.secondary,
                //   hintText: context.l10n.enterYourEmail,
                //   keyboardType: TextInputType.emailAddress,
                //   textInputAction: TextInputAction.done,
                //   prefixIcon: const Icon(
                //     Iconsax.sms,
                //     color: AppColors.disabled,
                //   ),
                //   onFieldSubmitted: (_) => _resetPassword(),
                //   validator: (value) {
                //     if (value == null || value.trim().isEmpty) {
                //       return context.l10n.pleaseEnterYourEmail;
                //     }

                //     if (!value.contains('@')) {
                //       return context.l10n.pleaseEnterValidEmail;
                //     }

                //     return null;
                //   },
                // ),
                Image.asset(
                  AppAssets.changeSettingPassword,
                  width: context.width,
                  color: context.isDarkMode
                      ? context.colorScheme.onSecondary
                      : context.colorScheme.primary,
                ),

                SizedBox(height: context.height * 0.015),

                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: _resetPassword,
                    child: Text(context.l10n.resetPassword),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
