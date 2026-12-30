import 'package:evently_app/core/providers/event_provider.dart';
import 'package:evently_app/core/providers/user_provider.dart';
import 'package:evently_app/features/add_event/screen/add_event_screen.dart';
import 'package:evently_app/features/auth/sign_up/screen/sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/networking/cache_helper.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/on_boarding_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/firebase_utils.dart';
import 'features/auth/login/screen/login_screen.dart';
import 'features/favorite_screen/screen/favorite_screen.dart';
import 'features/home_screen/screen/home_screen.dart';
import 'features/onboarding/screens/introduction_screen.dart';
import 'features/onboarding/screens/onboarding_screen_1.dart';
import 'features/profile_screen/screen/profile_screen.dart';
import 'features/tabs/screen/screen_tabs.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheHelper.init();

  final themeProvider = ThemeProvider();
  final localeProvider = LocaleProvider();
  final userProvider = UserProvider();
  final eventProvider = EventProvider();

  await themeProvider.loadTheme();
  await localeProvider.loadLocale();

  final bool onboardingSeen = await OnBoardingProvider.isSeen();

  final firebaseUser = FirebaseAuth.instance.currentUser;
  if (firebaseUser != null) {
    final user = await FirebaseUtils.readUserFromFirestore(firebaseUser.uid);
    if (user != null) {
      userProvider.updateUser(user);
    }
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: localeProvider),
        ChangeNotifierProvider.value(value: userProvider),
        ChangeNotifierProvider.value(value: eventProvider),
      ],
      child: MyApp(
        onboardingSeen: onboardingSeen,
        isLoggedIn: userProvider.currentUser != null,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.onboardingSeen,
    required this.isLoggedIn,
  });

  final bool onboardingSeen;
  final bool isLoggedIn;
  String getInitialRoute() {
    if (!onboardingSeen) {
      return EvenlyAppRoutes.onboarding1RouteName;
    } else if (isLoggedIn) {
      return EvenlyAppRoutes.screenTabsRouteName;
    } else {
      return EvenlyAppRoutes.loginScreenRouteName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      locale: localeProvider.locale,

      localizationsDelegates: AppLocalizations.localizationsDelegates,

      supportedLocales: AppLocalizations.supportedLocales,

      initialRoute: getInitialRoute(),

      routes: {
        EvenlyAppRoutes.onboarding1RouteName: (context) => OnboardingScreen1(),

        EvenlyAppRoutes.introductionScreenRouteName: (context) =>
            IntroductionScreen(),
        EvenlyAppRoutes.screenTabsRouteName: (context) => ScreenTabs(
          onAddEvent: () {
            Navigator.pushNamed(
              context,
              EvenlyAppRoutes.addEventScreenRouteName,
            );
          },
        ),
        EvenlyAppRoutes.homeScreenRouteName: (context) => HomeScreen(),
        EvenlyAppRoutes.favoriteScreenRouteName: (context) => FavoriteScreen(),
        EvenlyAppRoutes.profileScreenRouteName: (context) => ProfileScreen(),

        EvenlyAppRoutes.loginScreenRouteName: (context) => LoginScreen(),
        EvenlyAppRoutes.signupScreenRouteName: (context) => SignUpScreen(),
        EvenlyAppRoutes.addEventScreenRouteName: (context) => AddEventScreen(),
      },

      // home: ProductsParentScreen(),
      // home: DeactivateExample(),
    );
  }
}
