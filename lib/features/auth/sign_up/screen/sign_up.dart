import 'package:evently_app/core/model/user_model.dart';
import 'package:evently_app/core/providers/user_provider.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../../core/handlers/firebase_auth_error_handler.dart';
import '../../../../core/services/google_auth_service.dart';
import '../../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';
import '../../../../core/shared_widgets/custom_flutter_toast/custom_flutter_toast.dart';
import '../../../../core/shared_widgets/custom_text_form_field/custom_text_form_field.dart';
import '../../../../core/shared_widgets/dialog_utils/dialog_utils.dart';
import '../../../../core/size/app_size.dart';
import '../../../../core/utils/firebase_utils.dart';
import '../../../../l10n/app_localizations.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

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

  bool isLoading = false;
  bool isGoogleLoading = false;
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
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[_$@#!])[A-Za-z\d_$@#!]{8,}$',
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

  void setLoading(bool value) {
    if (!mounted) return;

    setState(() {
      isLoading = value;
    });
  }

  //todo: Flutter Toast:
  void showMessage({required String message, Color? backgroundColor}) {
    CustomFlutterToast.show(
      message: message,
      context: context,
      backgroundColor: backgroundColor,
    );
  }

  Future<UserCredential> createUserAccount() {
    return FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
  }

  Future<void> signUp() async {
    if (isLoading || isGoogleLoading) return;

    if (!(formKey.currentState?.validate() ?? false)) return;

    setLoading(true);

    DialogUtils.showLoading(
      context: context,
      loadingText: 'Creating account...',
    );

    try {
      // 1. Create account in Firebase Authentication
      final credential = await createUserAccount();

      // 2. Create user model
      final user = UserModel(
        id: credential.user!.uid,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
      );

      // 3. Save user data in Firestore
      await FirebaseUtils.addUserInFirestore(user);

      //save user provider:
      if (!mounted) return;
      var userProvider = context.read<UserProvider>();

      userProvider.updateUser(user);

      // 4. Hide loading dialog
      DialogUtils.hideLoading(context: context);

      // 5. Show success dialog
      DialogUtils.showMessage(
        context: context,
        title: 'Success',
        message: context.localization.userRegisteredSuccessfully,
        posActionName: 'OK',
        posAction: () {
          Navigator.of(context)
              .pushReplacementNamed(EvenlyAppRoutes.screenTabsRouteName);
        },
        barrierDismissible: false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      DialogUtils.hideLoading(context: context);

      DialogUtils.showMessage(
        context: context,
        title: 'Registration Failed',
        message: FirebaseAuthErrorHandler.handle(e, context.localization),
        posActionName: 'OK',
      );
    } catch (e) {
      debugPrint('Sign Up Error: $e');

      if (!mounted) return;

      DialogUtils.hideLoading(context: context);

      DialogUtils.showMessage(
        context: context,
        title: 'Error',
        message: context.localization.unexpectedError,
        posActionName: 'OK',
      );
    } finally {
      setLoading(false);
    }
  }

  Future<void> signInWithGoogle() async {
    if (isLoading || isGoogleLoading) return;

    setState(() {
      isGoogleLoading = true;
    });
    DialogUtils.showLoading(context: context, loadingText: 'Logging in...');
    try {
      final credential = await GoogleAuthService.signInWithGoogle();

      final firebaseUser = credential.user;

      if (firebaseUser == null) return;

      // Get user data from Firestore
      var user = await FirebaseUtils.readUserFromFirestore(firebaseUser.uid);

      // Create user document if it doesn't exist
      if (user == null) {
        user = UserModel(
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
        );

        await FirebaseUtils.addUserInFirestore(user);
      }

      if (!mounted) return;

      // Update UserProvider
      context.read<UserProvider>().updateUser(user);
      showMessage(message: context.localization.loginSuccessfully);

      Navigator.of(context)
          .pushReplacementNamed(EvenlyAppRoutes.screenTabsRouteName);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return;
      }

      if (!mounted) return;

      showMessage(
        message: context.localization.unexpectedError,
        backgroundColor: context.colorScheme.error,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      showMessage(
        message: FirebaseAuthErrorHandler.handle(e, context.localization),
        backgroundColor: context.colorScheme.error,
      );
    } catch (e) {
      if (!mounted) return;

      showMessage(
        message: context.localization.unexpectedError,
        backgroundColor: context.colorScheme.error,
      );
    } finally {
      if (mounted) {
        setState(() {
          isGoogleLoading = false;
        });
      }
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
                  keyboardType: TextInputType.emailAddress,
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
                  hintText: localizations.confirmPassword,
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
                  onButtonPressed: isLoading ? null : signUp,
                  height: height,
                  colorTheme: colors,
                  textTheme: textTheme,
                  isLoading: isLoading,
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
                  onButtonPressed: (isLoading || isGoogleLoading)
                      ? null
                      : signInWithGoogle,
                  height: height,
                  colorTheme: colors,
                  textTheme: textTheme,
                  isOutlined: true,
                  isLoading: isGoogleLoading,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
