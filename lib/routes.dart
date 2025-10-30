import 'package:flutter/material.dart';
import 'features/catalog/screens/brand_search_screen.dart';
import 'features/product/screens/product16_pro_screen.dart';
import 'features/product/screens/product17_pro_screen.dart';

class AppRoutes {
  static const catalog = '/';
  static const p16 = '/p16';
  static const p17 = '/p17';

  static Map<String, WidgetBuilder> map = {
    catalog: (_) => const BrandSearchScreen(),
    p16: (_) => const Product16ProScreen(),
    p17: (_) => const Product17ProScreen(),
  };
}
