import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class SparkleFAB extends StatelessWidget {
  final VoidCallback onPressed;

  const SparkleFAB({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      width: 65,
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
        shape: BoxShape.circle,
      ),
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 30),
      ),
    );
  }
}

class HeaderActionCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const HeaderActionCircle({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.teal.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.slate),
        onPressed: onPressed,
      ),
    );
  }
}
