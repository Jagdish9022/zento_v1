import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class RoundedInputField extends StatelessWidget {
  final String label;
  final String hint;
  final bool isSelector;
  final IconData? suffixIcon;

  const RoundedInputField({
    super.key,
    required this.label,
    required this.hint,
    this.isSelector = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textLight),
          ),
        ),
        if (isSelector)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.inputBg,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(hint, style: const TextStyle(fontWeight: FontWeight.w500)),
                if (suffixIcon != null) Icon(suffixIcon, size: 18, color: AppColors.teal),
              ],
            ),
          )
        else
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppColors.textLight.withOpacity(0.5)),
              filled: true,
              fillColor: AppColors.inputBg,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
      ],
    );
  }
}
