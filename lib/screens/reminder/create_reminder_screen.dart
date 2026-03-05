import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/rounded_input_field.dart';

class CreateReminderScreen extends StatelessWidget {
  const CreateReminderScreen({super.key});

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
                    'Create New Reminder',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.navy),
                  ),
                  const SizedBox(height: 30),
                  const RoundedInputField(label: 'Title', hint: 'e.g. Weekly Meeting'),
                  const SizedBox(height: 20),
                  const RoundedInputField(label: 'Category', hint: 'Select category', isSelector: true, suffixIcon: Icons.keyboard_arrow_down),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Expanded(child: RoundedInputField(label: 'Date', hint: 'Today', isSelector: true, suffixIcon: Icons.calendar_today)),
                      SizedBox(width: 15),
                      Expanded(child: RoundedInputField(label: 'Time', hint: '10:00 AM', isSelector: true, suffixIcon: Icons.access_time)),
                    ],
                  ),
                  const SizedBox(height: 40),
                  PrimaryButton(
                    text: 'Create Reminder',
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
            icon: const Icon(Icons.close, color: AppColors.navy),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
