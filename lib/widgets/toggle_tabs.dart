import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class ToggleTabs extends StatefulWidget {
  final List<String> tabs;
  final Function(int) onTabChanged;

  const ToggleTabs({
    super.key,
    required this.tabs,
    required this.onTabChanged,
  });

  @override
  State<ToggleTabs> createState() => _ToggleTabsState();
}

class _ToggleTabsState extends State<ToggleTabs> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.toggleBg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: List.generate(widget.tabs.length, (index) {
          return Expanded(
            child: _toggleButton(widget.tabs[index], activeIndex == index, () {
              setState(() => activeIndex = index);
              widget.onTabChanged(index);
            }),
          );
        }),
      ),
    );
  }

  Widget _toggleButton(String title, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: active
              ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: active ? AppColors.teal : AppColors.textLight,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
