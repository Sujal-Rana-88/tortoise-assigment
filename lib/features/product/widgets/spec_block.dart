import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SpecBlock extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const SpecBlock({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 26),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleMedium),
                const SizedBox(height: 6),
                Text(subtitle, style: text.bodySmall),
              ],
            ),
          )
        ],
      ),
    );
  }
}
