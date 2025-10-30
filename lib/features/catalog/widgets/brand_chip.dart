import 'package:flutter/material.dart';
import '../../../core/widgets/app_chip.dart';

class BrandChip extends StatelessWidget {
  final String label;
  final String iconUrl;
  final bool selected;
  final VoidCallback onTap;
  const BrandChip({
    super.key,
    required this.label,
    required this.iconUrl,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppChip(
      selected: selected,
      onTap: onTap,
      leading: CircleAvatar(
        radius: 14,
        backgroundColor: Colors.white,
        backgroundImage: NetworkImage(iconUrl),
      ),
      label: label,
    );
  }
}
