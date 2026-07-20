import 'package:flutter/material.dart';
import 'screens/smart_post_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SmartPostApp());
}

class SmartPostApp extends StatelessWidget {
  const SmartPostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oriflame Smart Post',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
      ),
      home: const SmartPostScreen(),
    );
  }
}
