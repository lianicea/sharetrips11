import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const ShareTripApp());
}

class ShareTripApp extends StatelessWidget {
  const ShareTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShareTrip',
      theme: ThemeData(
        fontFamily: 'Inter', // Palitan mo kung may preferred font ka
        scaffoldBackgroundColor: AppColors.bgLight,
      ),
      home: const LoginScreen(),
    );
  }
}