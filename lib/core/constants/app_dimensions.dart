import 'package:flutter/material.dart';

// Shared spacing/sizes so we're not sprinkling 16 and 12 everywhere
abstract class AppDimensions {
  AppDimensions._();

  static const double paddingXSmall = 4;
  static const double paddingSmall = 8;
  static const double paddingMedium = 12;
  static const double paddingLarge = 16;
  static const double paddingXLarge = 24;

  static const double tilePaddingHorizontal = 16;
  static const double tilePaddingVertical = 12;
  static const double listDividerHeight = 1;

  static const double buttonMinHeight = 48;
  static const double bottomBarPaddingHorizontal = 16;
  static const double bottomBarPaddingVertical = 8;

  static const double fontSizeSmall = 12;
  static const double fontSizeBody = 14;
  static const double fontSizeTitle = 16;

  static const double radiusSmall = 8;
  static const double radiusMedium = 16;

  static const EdgeInsets paddingAllSmall = EdgeInsets.all(paddingSmall);
  static const EdgeInsets paddingAllLarge = EdgeInsets.all(paddingLarge);
  static const EdgeInsets paddingHorizontalLarge =
      EdgeInsets.symmetric(horizontal: paddingLarge);
  static const EdgeInsets paddingVerticalSmall =
      EdgeInsets.symmetric(vertical: paddingSmall);
}
