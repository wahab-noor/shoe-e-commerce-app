import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoe_ecommerce/authentication/sign_up.dart';
import 'package:shoe_ecommerce/firebase_options.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';
import 'package:shoe_ecommerce/model/dark_theme_provider.dart';
import 'package:shoe_ecommerce/model/fav_shoe_model.dart';
import 'package:shoe_ecommerce/model/switch_provider.dart';
import 'package:shoe_ecommerce/splash_screen/home_screen.dart';
import 'package:shoe_ecommerce/splash_screen/onboarding_screens.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Check onboarding status
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

  runApp(MyApp(hasSeenOnboarding: hasSeenOnboarding));
}

class MyApp extends StatelessWidget {
  final bool hasSeenOnboarding;
  const MyApp({super.key, required this.hasSeenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Shoe()),
        ChangeNotifierProvider(create: (_) => FavouriteShoe()),
        ChangeNotifierProvider(create: (_) => SwitchProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            // theme: ThemeData.light(),
            // darkTheme: ThemeData.dark(),
            // themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
            home: _getInitialScreen(hasSeenOnboarding),
          );
        },
      ),
    );
  }

  /// Decide which screen to show first
  Widget _getInitialScreen(bool hasSeenOnboarding) {
    final user = FirebaseAuth.instance.currentUser;

    if (!hasSeenOnboarding) {
      return const OnboardingScreens();
    }

    if (user == null) {
      return const SignUpScreen();
    }

    return const Home2Screen(); // or HomeScreen if that's your actual home
  }
}
