import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class VoiceConversationScreen extends StatelessWidget {
  const VoiceConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            const Spacer(),
            const Text(
              'Listening...',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 40),
            _buildVoiceWaves(),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 60),
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.teal,
                child: Icon(Icons.mic, color: Colors.white, size: 40),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceWaves() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 40.0 + (index % 2 == 0 ? 20 : 0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}
