import 'package:flutter/widgets.dart';

/// Consistent spacing and corner-radius tokens across Android & Windows.
abstract final class BingoSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const EdgeInsets cardPadding = EdgeInsets.all(xl);
  static const EdgeInsets pagePaddingMobile = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: xl,
  );
  static const EdgeInsets pagePaddingDesktop = EdgeInsets.symmetric(
    horizontal: xxxl,
    vertical: xxl,
  );
}

abstract final class BingoRadii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;

  static final BorderRadius card = BorderRadius.circular(lg);
  static final BorderRadius chip = BorderRadius.circular(pill);
  static final BorderRadius input = BorderRadius.circular(md);
}
