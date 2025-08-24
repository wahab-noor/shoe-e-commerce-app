import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';
import 'package:shoe_ecommerce/model/dark_theme_provider.dart';
import 'package:shoe_ecommerce/model/fav_shoe_model.dart';
import 'package:shoe_ecommerce/model/switch_provider.dart';
import 'package:shoe_ecommerce/splash_screen/onboarding_screens.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyBTsNbO7G6oQW-sF53WRKp29D6GKAfImr8',
      appId: '1:699290197181:android:8083d1915fc96f16ca2bd4',
      messagingSenderId: '699290197181',
      projectId: 'authentication-63717',
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
            theme: ThemeData.light(), // define your light theme
            darkTheme: ThemeData.dark(), // define your dark theme
            themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const OnboardingScreens(),
          );
        },
      ),
    );
  }
}

