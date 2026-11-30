import 'package:flutter/material.dart';

import 'dbHelper.dart';
import 'home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Open (or create) the database before the app starts.
  await openMyDatabase();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FarmShare',
      // The whole app design is set here, once, so the screens stay simple.
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        // Light cream background.
        scaffoldBackgroundColor: const Color(0xFFF7F3E8),
        // Green app bar with white text.
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        // White text fields with a rounded border.
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
        ),
        // Big green buttons with white text.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
