import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/routes/app_router.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_divider.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_google_button.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_navigation_text.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      // Handle login.
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          AppAssets.logo,
          color: context.colorScheme.primary,
          width: context.width * 0.35,
        ),
      ),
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

                AuthHeader(title: context.l10n.loginToYourAccount),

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

                CustomTextFormField(
                  controller: passwordController,
                  fillColor: context.colorScheme.secondary,
                  hintText: context.l10n.enterYourPassword,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(
                    Iconsax.lock,
                    color: AppColors.disabled,
                  ),
                  onFieldSubmitted: (_) => _login(),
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

                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.forgetPassword);
                    },
                    child: Text(
                      context.l10n.forgotPassword,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: context.colorScheme.primary,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: context.height * 0.015),

                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: _login,
                    child: Text(context.l10n.login),
                  ),
                ),

                AuthNavigationText(
                  title: context.l10n.dontHaveAccount,
                  actionText: context.l10n.signUp,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.register);
                  },
                ),

                SizedBox(height: context.height * 0.005),

                const AuthDivider(),

                AuthGoogleButton(
                  title: context.l10n.loginWithGoogle,
                  onPressed: () {
                    // Handle Google login.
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
