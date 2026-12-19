
import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_divider.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_google_button.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_navigation_text.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      // Handle registration.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:   Image.asset(
          AppAssets.logo,
          color: context.colorScheme.primary,
          width: context.width * 0.35,
        ),),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.width * 0.05),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: context.height * 0.025,
              children: [
                SizedBox(height: context.height * 0.02),

                AuthHeader(
                  title: context.l10n.createYourAccount,
                ),

                // Name
                CustomTextFormField(
                  controller: nameController,
                  fillColor: context.colorScheme.secondary,
                  hintText: context.l10n.enterYourName,
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(
                    Iconsax.user,
                    color: AppColors.disabled,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return context.l10n.pleaseEnterYourName;
                    }

                    return null;
                  },
                ),

                // Email
                CustomTextFormField(
                  controller: emailController,
                  fillColor: context.colorScheme.secondary,
                  hintText: context.l10n.enterYourEmail,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(
                    Iconsax.sms,
                    color: AppColors.disabled,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return context.l10n.pleaseEnterYourEmail;
                    }

                    if (!value.contains('@')) {
                      return context.l10n.pleaseEnterValidEmail;
                    }

                    return null;
                  },
                ),

                // Password
                CustomTextFormField(
                  controller: passwordController,
                  fillColor: context.colorScheme.secondary,
                  hintText: context.l10n.enterYourPassword,
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(
                    Iconsax.lock,
                    color: AppColors.disabled,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.pleaseEnterYourPassword;
                    }

                    if (value.length < 8) {
                      return context.l10n.passwordATLeast8Characters;
                    }

                    return null;
                  },
                ),

                // Confirm Password
                CustomTextFormField(
                  controller: confirmPasswordController,
                  fillColor: context.colorScheme.secondary,
                  hintText: context.l10n.confirmYourPassword,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(
                    Iconsax.lock,
                    color: AppColors.disabled,
                  ),
                  onFieldSubmitted: (_) => _register(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.pleaseConfirmYourPassword;
                    }

                    if (value != passwordController.text) {
                      return context.l10n.passwordsDoNotMatch;
                    }

                    return null;
                  },
                ),

                SizedBox(height: context.height * 0.015),

                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: _register,
                    child: Text(context.l10n.signUp),
                  ),
                ),

                AuthNavigationText(
                  title: context.l10n.alreadyHaveAccount,
                  actionText: context.l10n.login,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                SizedBox(height: context.height * 0.005),

                const AuthDivider(),

                AuthGoogleButton(
                  title: context.l10n.signUpWithGoogle,
                  onPressed: () {
                    // Handle Google registration.
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
