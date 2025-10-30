import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/price_pill.dart';
import 'effective_price_sheet.dart';

class PriceBar extends StatelessWidget {
  const PriceBar({super.key});

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 10, 16, safe > 0 ? safe : 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: const PricePill(
                  title: 'DEVICE PRICE',
                  price: '₹ 1,38,963',
                  // subtitle: 'Monthly deduction ₹8,900',
                  accent: AppColors.black,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: PricePill(
                  title: 'EFFECTIVE PRICE',
                  price: '₹ 92,483',
                  // subtitle: 'Impact in net-salary',
                  accent: AppColors.priceEffective,
                  onTap: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const EffectivePriceSheet(),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: const StadiumBorder(),
              ),
              onPressed: () {},
              child: const Text('Add to cart', style: TextStyle(color: Colors.white),),
            ),
          ),
        ],
      ),
    );
  }
}
