import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EffectivePriceSheet extends StatelessWidget {
  const EffectivePriceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.62,
      minChildSize: 0.45,
      maxChildSize: 0.9,
      builder: (ctx, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: ListView(
            controller: controller,
            children: [
              // grabber
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // header
              Text(
                'EFFECTIVE PRICE',
                textAlign: TextAlign.center,
                style: text.labelMedium?.copyWith(
                  letterSpacing: 1.0,
                  color: Colors.black45,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'The effective price is the device’s cost after\nsavings, based on your payroll structure',
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: Colors.black87,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 18),

              // inner card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x11000000),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                  border: Border.all(color: const Color(0x0F000000)),
                ),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  children: [
                    // Tax slab
                    _TopRow(
                      title: 'Tax slab',
                      value: '30%',
                      trailing: const Icon(Icons.expand_more_rounded, size: 18),
                    ),
                    const _DashedDivider(),
                    // Effective price row (green)
                    _ValueRow(
                      title: 'Effective price of the device',
                      value: '₹ 92,483*',
                      titleColor: AppColors.priceEffective,
                      valueColor: AppColors.priceEffective,
                      subtitle:
                      'Price calculation based on selected tax slab',
                    ),
                    const _DashedDivider(),
                    // Impact in monthly in-hand
                    _ValueRow(
                      title: 'Impact in monthly in-hand',
                      value: '₹7,706*',
                      subtitle:
                      'You monthly in-hand salary will be\nreduced by this amount',
                    ),
                    const SizedBox(height: 8),
                    // Know more
                    Row(
                      children: [
                        Text(
                          'Know more',
                          style: text.bodyMedium?.copyWith(
                            color: AppColors.priceEffective,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(Icons.expand_more_rounded,
                            color: AppColors.priceEffective),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // CTA
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: const StadiumBorder(),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Okay! Understood',
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Top line with trailing chevron on the value side.
class _TopRow extends StatelessWidget {
  const _TopRow({required this.title, required this.value, this.trailing});

  final String title;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            value,
            style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 6),
            trailing!,
          ],
        ],
      ),
    );
  }
}

/// Title + right value, with a muted subtitle underneath (left-aligned).
class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.title,
    required this.value,
    this.subtitle,
    this.titleColor,
    this.valueColor,
  });

  final String title;
  final String value;
  final String? subtitle;
  final Color? titleColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: t.bodyMedium?.copyWith(
                    color: titleColor ?? Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                value,
                style: t.bodyMedium?.copyWith(
                  color: valueColor ?? Colors.black,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                subtitle!,
                style: t.bodySmall?.copyWith(color: Colors.black45, height: 1.2),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// a light dashed divider like the mock
class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: LayoutBuilder(
        builder: (_, c) {
          final dashWidth = 6.0;
          final dashSpace = 4.0;
          final count = (c.maxWidth / (dashWidth + dashSpace)).floor();
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              count,
                  (_) => Container(
                width: dashWidth,
                height: 1,
                color: const Color(0xFFE5E7EB),
              ),
            ),
          );
        },
      ),
    );
  }
}
