import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/screen.dart';
import '../widgets/brand_chip.dart';
import '../widgets/device_card.dart';
import '../widgets/search_field.dart';
import '../../product/screens/product16_pro_screen.dart';
import '../../product/screens/product17_pro_screen.dart';

class BrandSearchScreen extends StatefulWidget {
  const BrandSearchScreen({super.key});

  @override
  State<BrandSearchScreen> createState() => _BrandSearchScreenState();
}

class _BrandSearchScreenState extends State<BrandSearchScreen> {
  final controller = TextEditingController(text: 'Apple');
  int brandIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(horizontal: context.s(18));
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: pad.copyWith(top: context.s(14)),
                child: CatalogSearchField(controller: controller),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: pad.copyWith(top: context.s(20)),
                child: Text('Search from popular brands',
                    style: Theme.of(context).textTheme.titleMedium),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: pad.copyWith(top: 12),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    BrandChip(
                      label: 'Apple',
                      iconUrl:
                      'https://rukminim2.flixcart.com/image/160/160/prod-fk-cms-brand-images/9d5696196cfb3f4440ca99b1018c8ff91a53716d1948ba73ee3bb68f36571d7a.jpg?q=90',
                      selected: brandIndex == 0,
                      onTap: () => setState(() => brandIndex = 0),
                    ),
                    BrandChip(
                      label: 'Google',
                      iconUrl:
                      'https://rukminim2.flixcart.com/image/160/160/cms-brand/e5e7f2f1c25176753af9c4390b9c0124712a01145d504876f32d2cac02b69eec.jpg?q=90',
                      selected: brandIndex == 1,
                      onTap: () => setState(() => brandIndex = 1),
                    ),
                    BrandChip(
                      label: 'Motorola',
                      iconUrl:
                      'https://rukminim2.flixcart.com/image/160/160/cms-brand/866146027185462854b3d1c1a03f67a67adea7eaadfc0daf8798f3e3c2cc807b.jpg?q=90',
                      selected: brandIndex == 2,
                      onTap: () => setState(() => brandIndex = 2),
                    ),
                    BrandChip(
                      label: 'OnePlus',
                      iconUrl:
                      'https://rukminim2.flixcart.com/image/160/160/prod-fk-cms-brand-images/a58a41ba254f8bb3cf8d32f4b9cb056dc892a6cb042273deee1d9e750d35621c.jpg?q=90',
                      selected: brandIndex == 3,
                      onTap: () => setState(() => brandIndex = 3),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: pad.copyWith(top: context.s(24), bottom: 8),
                child: Text('Available devices',
                    style: Theme.of(context).textTheme.titleMedium),
              ),
            ),
            SliverPadding(
              padding: pad.copyWith(bottom: context.s(24)),
              sliver: SliverGrid.builder(
                itemCount: 8,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisExtent: 140, crossAxisSpacing: 8, mainAxisSpacing: 8),
                itemBuilder: (context, i) {
                  final items = [
                    ('iPhone 16', 'https://www.apple.com/v/iphone/home/cg/images/overview/chapternav/nav_iphone_16__kcscr25z9num_large_2x.png'),
                    ('iPhone 17 Pro', 'https://store.storeimages.cdn-apple.com/1/as-images.apple.com/is/iphone-17pro-digitalmat-gallery-5-202509?wid=728&hei=666&fmt=p-jpg&qlt=95&.v=ekJPc2lPUlRuRk50SkcyOVdnU1d0TjFla0N0Znl3UThxdjB3SW91ZDVJeG1hWkZ6UHNRSXhlQnZJMURpUmV1QW8xUkhYejcxalRvY0FPQVpMcmoxMDlLQzdVZ2V3VnpqcXFKTGxlK1dFUXpucGszV1kvUjNNUmdVQ1lGWXlTekY'),
                    ('iPhone 16 Pro', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/f/9/0/-original-imahggex9mdtt4se.jpeg?q=70'),
                    ('iPhone 16 Pro Max', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/b/f/5/-original-imahggexm5yafhez.jpeg?q=70'),
                    ('MacBook Pro', 'https://rukminim2.flixcart.com/image/312/312/xif0q/computer/7/r/w/-original-imaguw3hpuzcwvdp.jpeg?q=70'),
                    ('iPad Pro', 'https://rukminim2.flixcart.com/image/312/312/xif0q/tablet/7/g/l/-original-imahfey6bujht88k.jpeg?q=70'),
                    ('iPhone 15', 'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/k/l/l/-original-imagtc5fz9spysyk.jpeg?q=70&crop=false'),
                    ('iPhone 15 Plus', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/a/c/k/-original-imagtc5fuzkvczr7.jpeg?q=70'),
                  ];
                  final item = items[i];
                  return DeviceCard(
                    title: item.$1,
                    imageUrl: item.$2,
                    onTap: () {
                      if (item.$1.contains('16 Pro')) {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const Product16ProScreen()));
                      } else {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const Product17ProScreen()));
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
