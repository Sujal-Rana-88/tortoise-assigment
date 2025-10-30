import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ColorDot extends StatelessWidget {
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  const ColorDot({super.key, required this.color, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 26,
      child: Container(
        width: 38, height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: selected ? Colors.black : AppColors.border, width: selected ? 2 : 1),
          color: color,
        ),
      ),
    );
  }
}

class StorageChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const StorageChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return InkWell(
      onTap: onTap,
      borderRadius: radius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.white : AppColors.chipBg,
          borderRadius: radius,
          border: Border.all(color: selected ? Colors.black : AppColors.border, width: selected ? 1.4 : 1),
        ),
        child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
