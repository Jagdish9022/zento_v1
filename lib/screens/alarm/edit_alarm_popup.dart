import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/primary_button.dart';

class EditAlarmPopup extends StatelessWidget {
  const EditAlarmPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Alarm Details',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.navy),
              ),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
            ],
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              '07:30 AM',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.navy),
            ),
          ),
          const SizedBox(height: 30),
          PrimaryButton(
            text: 'Save Changes',
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 10),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Alarm is ', style: TextStyle(color: AppColors.textLight)),
                const Text('ON', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.bold)),
                Switch(value: true, onChanged: (val) {}, activeColor: AppColors.teal),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void showEditAlarmPopup(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const EditAlarmPopup(),
  );
}
