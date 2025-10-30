import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PricePill extends StatelessWidget {
  final String title;
  final String price;
  final String? subtitle;
  final Color accent;
  final VoidCallback? onTap;
  const PricePill({
    super.key,
    required this.title,
    required this.price,
    this.subtitle,
    required this.accent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 86,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: text.bodySmall),
              const SizedBox(height: 4),
              Text(price,
                  style: text.titleMedium!.copyWith(
                    fontSize: 18,
                    color: accent,
                    fontWeight: FontWeight.w700,
                  )),
              if (subtitle != null) ...[
                const Spacer(),
                Text(subtitle!, style: text.bodySmall),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
