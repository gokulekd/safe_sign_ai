import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';
import 'package:safe_sign_ai/presentation/screens/onboarding_screen.dart';

void main() {
  runApp(const ProviderScope(child: SafeSignApp()));
}

class SafeSignApp extends StatelessWidget {
  const SafeSignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeSign AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        primaryColor: AppColors.primary,
        fontFamily: '.SF Pro Display', // Default iOS Font or similar
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const OnboardingScreen().animate().fadeIn(duration: 500.ms),
    );
  }
}
