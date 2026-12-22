import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/shared_widgets/custom_app_bar/custome_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';
import '../../../../core/shared_widgets/custom_text_form_field/custom_text_form_field.dart';
import '../../../../core/size/app_size.dart';
import '../../../../l10n/app_localizations.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static String routeName = 'sign_up_screen';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  String? validateName(String? value) {
    final localizations = AppLocalizations.of(context)!;

    if (value == null || value.trim().isEmpty) {
      return localizations.pleaseEnterName;
    }

    return null;
  }

  String? validateEmail(String? value) {
    final localizations = AppLocalizations.of(context)!;

    if (value == null || value.trim().isEmpty) {
      return localizations.pleaseEnterEmail;
    }

    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return localizations.invalidEmail;
    }

    return null;
  }

  String? validatePassword(String? value) {
    final localizations = AppLocalizations.of(context)!;

    if (value == null || value.isEmpty) {
      return localizations.pleaseEnterPassword;
    }

    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).+$',
    );

    if (!passwordRegex.hasMatch(value)) {
      return localizations.invalidPassword;
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    final localizations = AppLocalizations.of(context)!;

    if (value == null || value.isEmpty) {
      return localizations.pleaseConfirmPassword;
    }

    if (value != passwordController.text) {
      return localizations.passwordsDoNotMatch;
    }

    return null;
  }

  void signUp() {
    if (formKey.currentState!.validate()) {
      Navigator.of(context)
          .pushReplacementNamed(EvenlyAppRoutes.screenTabsRouteName);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    final localizations = context.localization;
    final height = context.height;

    return Scaffold(
      appBar: buildCustomAppBar(context: context),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20)
              .copyWith(top: 48, bottom: 24),

          child: Form(
            key: formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  localizations.signUpTitle,
                  style: textTheme.headlineMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),

                const SizedBox(height: 20),

                // Name
                CustomTextFormField(
                  controller: nameController,
                  hintText: localizations.enterYourName,
                  validator: validateName,
                  prefixIcon: Icon(Icons.person_outline, color: colors.outline),
                  fillColor: colors.surface,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  focusedBorderColor: colors.primary,
                ),

                const SizedBox(height: 16),
                //Email

                CustomTextFormField(
                  controller: emailController,
                  hintText: localizations.emailAddress,
                  validator: validateEmail,
                  prefixIcon: Icon(Icons.mail_outline, color: colors.outline),
                  fillColor: colors.surface,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  focusedBorderColor: colors.primary,
                ),

                const SizedBox(height: 16),
                // Password
                CustomTextFormField(
                  controller: passwordController,
                  hintText: localizations.password,
                  validator: validatePassword,
                  prefixIcon: Icon(Icons.lock_outline, color: colors.outline),
                  fillColor: colors.surface,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  focusedBorderColor: colors.primary,
                  obscureText: isPasswordHidden,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                    icon: isPasswordHidden
                        ? Icon(
                            Icons.visibility_off_outlined,
                            color: colors.outline,
                          )
                        : Icon(
                            Icons.visibility_outlined,
                            color: colors.outline,
                          ),
                  ),
                ),
                const SizedBox(height: 16),

                // Confirm Password
                CustomTextFormField(
                  controller: confirmPasswordController,
                  hintText: localizations.password,
                  validator: validateConfirmPassword,
                  prefixIcon: Icon(Icons.lock_outline, color: colors.outline),
                  fillColor: colors.surface,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  focusedBorderColor: colors.primary,
                  obscureText: isConfirmPasswordHidden,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isConfirmPasswordHidden = !isConfirmPasswordHidden;
                      });
                    },
                    icon: isConfirmPasswordHidden
                        ? Icon(
                            Icons.visibility_off_outlined,
                            color: colors.outline,
                          )
                        : Icon(
                            Icons.visibility_outlined,
                            color: colors.outline,
                          ),
                  ),
                ),
                const SizedBox(height: 48),

                // Sign Up Button
                CustomElevatedButton(
                  text: localizations.signUp,
                  onButtonPressed: signUp,
                  height: height,
                  colorTheme: colors,
                  textTheme: textTheme,
                ),

                const SizedBox(height: 16),

                // Login Navigation
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        localizations.alreadyHaveAccount,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            EvenlyAppRoutes.loginScreenRouteName,
                          );
                        },
                        child: Text(
                          localizations.login,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Or Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: colors.outlineVariant)),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        localizations.or,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ),

                    Expanded(child: Divider(color: colors.outlineVariant)),
                  ],
                ),

                const SizedBox(height: 20),

                // Google Button
                CustomElevatedButton(
                  text: localizations.signUpWithGoogle,
                  onButtonPressed: () {},
                  height: height,
                  colorTheme: colors,
                  textTheme: textTheme,
                  isOutlined: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
