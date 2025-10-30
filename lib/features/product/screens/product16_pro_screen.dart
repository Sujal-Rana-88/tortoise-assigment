import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/screen.dart';
import '../../../core/widgets/app_back_button.dart';
import '../widgets/price_bar.dart';

class Product16ProScreen extends StatefulWidget {
  const Product16ProScreen({super.key});

  @override
  State<Product16ProScreen> createState() => _Product16ProScreenState();
}

class _Product16ProScreenState extends State<Product16ProScreen> {
  final _pageCtrl = PageController();
  int _page = 0;
  int color = 0;   // selected finish index
  int storage = 0;

  /// Show all marketing images by default (button says "Show less")
  bool _showAllMarketing = true;

  final _images = const [
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/v/a/b/-original-imahggexextjawug.jpeg?q=70&crop=false',
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/b/f/5/-original-imahggexm5yafhez.jpeg?q=70',
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/f/9/0/-original-imahggex9mdtt4se.jpeg?q=70',
  ];

  /// Marketing tiles
  final _marketingImages = const [
    // HERO (first – always visible)
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/x/c/q/-original-imahft5njwbfyz5u.jpeg?q=70&crop=false',
    // Grid items
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/c/k/m/-original-imahft5nz2k5gfm3.jpeg?q=70&crop=false',
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/5/i/n/-original-imahft5ndwfkx6ez.jpeg?q=70&crop=false',
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/q/m/5/-original-imahft5nh6hqzt4g.jpeg?q=70&crop=false',
    'https://rukminim2.flixcart.com/image/416/416/xif0q/mobile/p/o/c/-original-imahft5nzmgz2agc.jpeg?q=70&crop=false',
  ];

  // finishes
  static const _finishes = <Color>[
    Color(0xFF1E3A34),
    Color(0xFFD5DFD8),
    Color(0xFFEFE5B8),
    Color(0xFFE6CBD0),
    Color(0xFFD8E0E4),
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(horizontal: context.s(16));
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                // Sticky Top bar
                SliverAppBar(
                  leading: const AppBackButton(),
                  centerTitle: true,
                  title: const Text(
                    'iPhone 16 Pro',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 0,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  pinned: true,
                  automaticallyImplyLeading: false,
                ),

                // Shipping banner
                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad.copyWith(top: context.s(6)),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6EEDD),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.local_shipping_outlined, color: Color(0xFF8A5A2E)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Shipping starts from 19th September onwards',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF8A5A2E),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Carousel
                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad.copyWith(top: context.s(14)),
                    child: Column(
                      children: [
                        Container(
                          height: context.h * 0.35,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: PageView.builder(
                            controller: _pageCtrl,
                            itemCount: _images.length,
                            onPageChanged: (i) => setState(() => _page = i),
                            itemBuilder: (_, i) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Image.network(_images[i], fit: BoxFit.contain),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _images.length,
                                (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _page == i ? 16 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _page == i ? Colors.grey.shade600 : Colors.grey.shade400,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Care banner
                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad.copyWith(top: context.s(10)),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F4D3A),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.16),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.verified_user, size: 18, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Protected with Tortoise Corporate Care',
                              style: text.bodyMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // FINISH / Pick a color
                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          'FINISH',
                          style: text.labelLarge?.copyWith(
                            letterSpacing: .8,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('Pick a color', style: text.titleMedium),
                        const SizedBox(height: 12),

                        Row(
                          children: List.generate(_finishes.length, (i) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 14),
                              child: _FinishColorDot(
                                fill: _finishes[i],
                                selected: color == i,
                                onTap: () => setState(() => color = i),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 24),
                        Text('Storage', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text('How much space do you need?', style: text.titleMedium),
                        const SizedBox(height: 12),

                        // Storage chips
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            StorageChip(label: '128 GB', selected: storage == 0, onTap: () => setState(() => storage = 0)),
                            StorageChip(label: '256 GB', selected: storage == 1, onTap: () => setState(() => storage = 1)),
                            StorageChip(label: '512 GB', selected: storage == 2, onTap: () => setState(() => storage = 2)),
                            StorageChip(label: '1 TB', selected: storage == 3, onTap: () => setState(() => storage = 3)),
                          ],
                        ),
                        const SizedBox(height: 22),
                      ],
                    ),
                  ),
                ),

                /// ===== Marketing images section (BLACK container, r=8) =====
                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad.copyWith(bottom: context.s(12)),
                    child: _MarketingSection(
                      images: _marketingImages,
                      showAll: _showAllMarketing,
                      onToggle: () => setState(() => _showAllMarketing = !_showAllMarketing),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: pad.copyWith(bottom: context.s(120)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 90),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const Align(alignment: Alignment.bottomCenter, child: PriceBar()),
          ],
        ),
      ),
    );
  }
}

/// ===== Marketing grid widget (black card) =====
class _MarketingSection extends StatelessWidget {
  const _MarketingSection({
    required this.images,
    required this.showAll,
    required this.onToggle,
  });

  final List<String> images;
  final bool showAll;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    final hero = images.isNotEmpty ? images.first : null;
    final gridImages = showAll && images.length > 1 ? images.sublist(1) : const <String>[];

    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Built for Apple Intelligence',
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 10),

          // HERO card (always)
          if (hero != null)
            _MarketingCard(
              imageUrl: hero,
              height: 180,
            ),

          // Grid (only when expanded)
          if (gridImages.isNotEmpty) const SizedBox(height: 10),
          if (gridImages.isNotEmpty)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: gridImages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (_, i) => _MarketingCard(imageUrl: gridImages[i]),
            ),

          const SizedBox(height: 8),

          /// Right-aligned Show more / Show less control (green)
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black, // stays seamless with card
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      showAll ? 'Show less' : 'Show more',
                      style: text.bodyLarge?.copyWith(
                        color: _accentTeal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: _accentTeal, width: 2),
                      ),
                      child: Icon(
                        showAll ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        size: 18,
                        color: _accentTeal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MarketingCard extends StatelessWidget {
  const _MarketingCard({
    required this.imageUrl,
    this.height = 140,
  });

  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: height == 180 ? (16 / 9) : 1.2,
        child: Container(
          color: Colors.black12,
          child: Image.network(imageUrl, fit: BoxFit.cover),
        ),
      ),
    );
  }
}

/// ===== Styles =====
const _accentTeal = Color(0xFF10B39A); // green accent used app-wide
const _innerRingGrey = Color(0xFFE5E7EB);

class _FinishColorDot extends StatelessWidget {
  const _FinishColorDot({
    required this.fill,
    required this.selected,
    required this.onTap,
  });

  final Color fill;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? _accentTeal : Colors.transparent,
            width: selected ? 3 : 0,
          ),
        ),
        padding: const EdgeInsets.all(3),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fill,
            border: Border.all(color: _innerRingGrey, width: 1.5),
          ),
        ),
      ),
    );
  }
}

class StorageChip extends StatelessWidget {
  const StorageChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? _accentTeal : const Color(0xFFEFEFEF),
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? _accentTeal : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: selected ? 8 : 0,
                  height: selected ? 8 : 0,
                  decoration: const BoxDecoration(
                    color: _accentTeal,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
