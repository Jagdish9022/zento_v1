import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const ZentoApp());
}

class ZentoApp extends StatelessWidget {
  const ZentoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zento',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
