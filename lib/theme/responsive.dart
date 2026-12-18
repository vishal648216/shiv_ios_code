import 'package:flutter/material.dart';

/// Central responsive helper so the UI stays balanced on every phone size —
/// from compact 320dp devices up to large phones, tablets and foldables.
///
/// Breakpoints (logical width):
///  * compact  < 360dp  (small phones)
///  * regular  360–599dp (most phones)
///  * large    600dp+   (big phones / tablets / foldables)
class AppResponsive {
  const AppResponsive._();

  static double widthOf(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static bool isCompact(BuildContext context) => widthOf(context) < 360;
  static bool isLarge(BuildContext context) => widthOf(context) >= 600;
  static bool isTablet(BuildContext context) => widthOf(context) >= 600;

  /// Comfortable horizontal page padding for the current width.
  static double pagePadding(BuildContext context) {
    final w = widthOf(context);
    if (w < 360) return 14;
    if (w < 600) return 16;
    return 24;
  }

  static EdgeInsets pageInsets(BuildContext context) =>
      EdgeInsets.symmetric(horizontal: pagePadding(context));

  /// Max content width — keeps lists/cards from stretching edge-to-edge
  /// on tablets and large phones.
  static double maxContentWidth(BuildContext context) {
    final w = widthOf(context);
    if (w >= 900) return 720;
    if (w >= 600) return 560;
    return double.infinity;
  }

  /// Wraps [child] in a centred, width-capped container when the screen
  /// is large enough that full-bleed content would look stretched.
  static Widget constrain(BuildContext context, Widget child) {
    final maxW = maxContentWidth(context);
    if (maxW.isInfinite) return child;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxW),
        child: child,
      ),
    );
  }

  /// Extra bottom clearance needed so scrollable content is never hidden
  /// behind the floating glass bottom nav (incl. gesture-bar inset).
  static double bottomNavClearance(BuildContext context) =>
      118 + MediaQuery.viewPaddingOf(context).bottom;

  /// Small phones get slightly shorter hero imagery so more content
  /// stays above the fold.
  static double scaledHeight(
    BuildContext context,
    double regular, {
    double compact = 0,
    double large = 0,
  }) {
    if (isCompact(context) && compact > 0) return compact;
    if (isLarge(context) && large > 0) return large;
    return regular;
  }
}
