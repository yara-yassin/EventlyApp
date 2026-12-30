import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../../core/handlers/firebase_auth_error_handler.dart';
import '../../../../core/model/user_model.dart';
import '../../../../core/providers/user_provider.dart';
import '../../../../core/services/google_auth_service.dart';
import '../../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';
import '../../../../core/shared_widgets/custom_text_form_field/custom_text_form_field.dart';
import '../../../../core/shared_widgets/dialog_utils/dialog_utils.dart';
import '../../../../core/size/app_size.dart';
import '../../../../core/utils/firebase_utils.dart';
import '../../../../l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordHidden = true;

  bool isLoading = false;
  bool isGoogleLoading = false;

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
    if (value == null || value.isEmpty) {
      return context.localization.pleaseEnterPassword;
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
  void showMessage({
    required String message,
    Color? backgroundColor,
    Color? textColor,
    ToastGravity? gravity,
    Toast? length,
  }) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: backgroundColor ?? context.colorScheme.primary,
      textColor: textColor ?? context.colorScheme.onPrimary,
      gravity: gravity ?? ToastGravity.BOTTOM,
      toastLength: length ?? Toast.LENGTH_SHORT,
    );
  }

  Future<UserCredential> loginUser() {
    return FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
  }

  Future<void> login() async {
    if (isLoading || isGoogleLoading) return;

    if (!(formKey.currentState?.validate() ?? false)) return;

    setLoading(true);

    DialogUtils.showLoading(context: context, loadingText: 'Logging in...');

    try {
      // 1. Login with Firebase Authentication
      final credential = await loginUser();
      final user = await FirebaseUtils.readUserFromFirestore(
        credential.user!.uid,
      );

      if (!mounted) return;

      if (user == null) {
        throw Exception('User data not found');
      }
      var userProvider = context.read<UserProvider>();

      userProvider.updateUser(user);
      // 2. Hide loading dialog
      DialogUtils.hideLoading(context: context);

      // 3. Navigate to Home
      Navigator.of(context)
          .pushReplacementNamed(EvenlyAppRoutes.screenTabsRouteName);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      // Hide loading dialog
      DialogUtils.hideLoading(context: context);

      // Show error dialog
      DialogUtils.showMessage(
        context: context,
        message: FirebaseAuthErrorHandler.handle(e, context.localization),
        barrierDismissible: false,
        posActionName: 'OK',
      );
    } catch (e) {
      debugPrint('Login Error: $e');

      if (!mounted) return;

      // Hide loading dialog
      DialogUtils.hideLoading(context: context);

      // Show unexpected error dialog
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
      DialogUtils.hideLoading(context: context);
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
    emailController.dispose();
    passwordController.dispose();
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
                  localizations.loginTitle,
                  style: textTheme.headlineMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),

                const SizedBox(height: 20),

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
                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      localizations.forgottenPassword,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: colors.primary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Login Button
                CustomElevatedButton(
                  text: localizations.login,
                  onButtonPressed: isLoading ? null : login,
                  height: height,
                  colorTheme: colors,
                  textTheme: textTheme,
                  isLoading: isLoading,
                ),

                const SizedBox(height: 36),

                // Sign Up Navigation
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        localizations.dontHaveAccount,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            EvenlyAppRoutes.signupScreenRouteName,
                          );
                        },
                        child: Text(
                          localizations.signUp,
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
                  text: localizations.loginWithGoogle,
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
