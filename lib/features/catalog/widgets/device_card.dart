import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class DeviceCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;
  const DeviceCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    final text = Theme.of(context).textTheme;
    return InkWell(
      borderRadius: radius,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: radius,
          border: Border.all(color: AppColors.border),
        ),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(title, style: text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
