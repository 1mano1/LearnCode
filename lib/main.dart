import 'package:flutter/material.dart';
import 'package:learncode_app/screens/login_screen.dart';
import 'package:learncode_app/utils/app_theme.dart'; // Import the new app theme

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LearnCode',
      theme: AppTheme.darkTheme, // Use the custom dark theme
      // We will define routes here for navigation
      home: const LoginScreen(), // The first screen shown to the user
      debugShowCheckedModeBanner: false,
    );
  }
}
