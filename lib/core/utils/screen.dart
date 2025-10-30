import 'package:flutter/material.dart';

/// Handy responsive helpers.
extension ScreenX on BuildContext {
  Size get _size => MediaQuery.sizeOf(this);
  double get h => _size.height;
  double get w => _size.width;

  /// Scale paddings/margins gently across phones.
  double s(double base) {
    final shortest = _size.shortestSide;
    // tuned for phones 320–440dp shortest side
    final factor = (shortest / 375).clamp(0.85, 1.15);
    return base * factor;
  }
}
