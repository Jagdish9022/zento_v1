import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/reminder_card.dart';
import '../../widgets/toggle_tabs.dart';
import '../../widgets/floating_buttons.dart';
import '../reminder/create_reminder_screen.dart';
import '../ai/ai_chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: ToggleTabs(
                tabs: const ['Events', 'Alarms'],
                onTabChanged: (index) {},
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: const [
                  ReminderCard(
                    category: 'Family',
                    title: "Mom's Birthday",
                    time: 'May 20, 10:00 AM',
                    icon: Icons.cake,
                  ),
                  ReminderCard(
                    category: 'Health',
                    title: 'Dentist Appointment',
                    time: 'June 5, 2:30 PM',
                    icon: Icons.medical_services_outlined,
                  ),
                  ReminderCard(
                    category: 'Work',
                    title: 'Project Deadline',
                    time: 'June 12, 11:59 PM',
                    icon: Icons.assignment_outlined,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SparkleFAB(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateReminderScreen()));
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.teal,
                child: Text('z', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              const Text(
                'zento',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          Row(
            children: [
              HeaderActionCircle(
                icon: Icons.chat_bubble_outline,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIChatScreen())),
              ),
              const SizedBox(width: 10),
              HeaderActionCircle(
                icon: Icons.add,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateReminderScreen())),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
