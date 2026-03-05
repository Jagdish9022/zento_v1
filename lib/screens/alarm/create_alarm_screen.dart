import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/rounded_input_field.dart';

class CreateAlarmScreen extends StatelessWidget {
  const CreateAlarmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(25),
                children: [
                  const Text(
                    'Set New Alarm',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.navy),
                  ),
                  const SizedBox(height: 40),
                  const Center(
                    child: Text(
                      '07:30',
                      style: TextStyle(fontSize: 80, fontWeight: FontWeight.w200, color: AppColors.navy),
                    ),
                  ),
                  const Center(
                    child: Text(
                      'AM',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.teal),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const RoundedInputField(label: 'Label', hint: 'Wake up'),
                  const SizedBox(height: 20),
                  const RoundedInputField(label: 'Repeat', hint: 'Mon, Tue, Wed, Thu, Fri', isSelector: true, suffixIcon: Icons.keyboard_arrow_right),
                  const SizedBox(height: 40),
                  PrimaryButton(
                    text: 'Set Alarm',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.navy),
            onPressed: () => Navigator.pop(context),
          ),
          const Text('Custom Alarm', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
          const SizedBox(width: 48), // Spacer
        ],
      ),
    );
  }
}
