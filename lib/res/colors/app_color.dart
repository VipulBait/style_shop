import 'package:material_ui/material_ui.dart';

class AppColor {
  AppColor._();

  static const Color primary = Color(0xFF0A6352);
  static const Color primaryColorTwo = Color(0xFF087A68);
  static const Color secondary = Color(0xFFFFF1D8);
  static const Color appBackground = Color(0xFFFFFCF5);
  static const Color appBackgroundTwo = Color(0xFFF8F8F4);
  static const Color textColorBlack = Color(0xFF173C34);
  static const Color textColorWhite = Color(0xFFFFFFFF);
  static const Color textColorSecondary = Color(0xFFFFE8C2);
  static const Color textColorPrimary = Color(0xFF0A6352);
  static const Color textColorSuccess = Color(0xFF0A6352);

  static const Color textColorLabel = Color(0xFF62736C);
  static const Color textFieldBg = Color(0xFFF8F8F4);
  static const Color textFieldBorder = Color(0xFFD8E1DC);
  static const Color success = Color(0xFF0A6352);
  static const Color error = Color(0xFFB74435);
  static const Color active = Color(0xFFFF6E4F);
  static const Color errorCont = Color(0xFFFFD7CC);
  static const Color buttonDisable = Color(0xFF9B9B91);
  static const Color darkGreen = Color(0xFF06483D);

  static const Color menuSelected = Color(0xFF0A6352);
  static const Color menuSelected50 = Color(0xFF9CC7B9);
  static const Color menuPaused = Color(0xFFFF6E4F);
  static const Color menuPaused50 = Color(0xFFFFB5A0);

  static const Color cuisineHealthyZoneCardPrimary = Color(0xFF0A6352);
  static const Color cuisineHealthyZoneCardSecondary = Color(0xFFB5D9CE);
  static const Color journeyDiscountMessageColor = Color(0xFF173C34);

  static const Color proteinColor = Color(0xFF0A6352);
  static const Color carbsColor = Color(0xFFFF6E4F);
  static const Color fatColor = Color(0xFFFFC462);
  static const Color kcalColor = Color(0xFF173C34);
  static const Color renewNudgeColor = Color(0xFFFF6E4F);

  static const Color subscriptionNotificationColor = Color(0xFFFF6E4F);
  static const Color renewNotificationColor = Color(0xFF0A6352);
  static const Color paymentFailedNotificationColor = Color(0xFFFFC462);
}

extension AppContext on BuildContext {
  Size get size => MediaQuery.sizeOf(this);
  double get customWidth => size.width;
  double get customHeight => size.height;
}
