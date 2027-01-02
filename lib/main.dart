
import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'theme_manager.dart';
import 'service/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ThemeManager.instance.loadTheme();

  // Initialize local notifications
  await NotificationService.initialize();

  runApp(const FlavoriaApp());
}

class FlavoriaApp extends StatelessWidget {
  const FlavoriaApp({super.key});

  static const Color burgundy = Color(0xFF651D32);
  static const Color gold = Color(0xFFD6A65D);
  static const Color ivory = Color(0xFFF8F0E5);
  static const Color cocoa = Color(0xFF49332F);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ThemeManager.instance,
      builder: (context, child) {
        return MaterialApp(
          title: 'FLAVORIA',
          debugShowCheckedModeBanner: false,

          themeMode: ThemeManager.instance.themeMode,

          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: ivory,
            colorScheme: ColorScheme.fromSeed(
              seedColor: burgundy,
              brightness: Brightness.light,
              primary: burgundy,
              secondary: gold,
              surface: Colors.white,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: burgundy,
              foregroundColor: ivory,
            ),
            cardTheme: const CardThemeData(
              color: Colors.white,
              elevation: 2,
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF211B1D),
            colorScheme: ColorScheme.fromSeed(
              seedColor: burgundy,
              brightness: Brightness.dark,
              primary: gold,
              secondary: gold,
              surface: const Color(0xFF352A2D),
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF211B1D),
              foregroundColor: ivory,
            ),
            cardTheme: const CardThemeData(
              color: Color(0xFF352A2D),
              elevation: 2,
            ),
          ),

          home: const WelcomeScreen(),
        );
      },
    );
  }
}