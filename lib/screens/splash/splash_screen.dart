import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    });

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.teal,
              child: Text('z', style: TextStyle(fontSize: 60, color: Colors.white, fontWeight: FontWeight.w200)),
            ),
            const SizedBox(height: 20),
            const Text(
              'zento',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.navy),
            ),
            const SizedBox(height: 40),
            Text(
              'PRIVACY FOCUSED REMINDERS',
              style: TextStyle(fontSize: 14, color: AppColors.textLight.withOpacity(0.6), letterSpacing: 1.5),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 40),
        child: Text(
          'SECURE & OFFLINE',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: AppColors.textLight.withOpacity(0.4), letterSpacing: 1.2),
        ),
      ),
    );
  }
}
