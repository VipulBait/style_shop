import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/res/colors/app_color.dart';

class AppFonts {
  AppFonts._();

  static const String primary = 'Aptos';
  static const String secondary = 'Obviously-Black';
}

class AppTextStyles {
  AppTextStyles._();

  static TextStyle base({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    String fontFamily = AppFonts.primary,
    Color? color,
    TextDecoration decoration = TextDecoration.none,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    fontFamily: fontFamily,
    color: color ?? AppColor.textColorBlack,
    decoration: decoration,
  );

  static TextStyle mainHeading({
    double fontSize = 36,
    Color? color,
    FontWeight fontWeight = FontWeight.bold,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontFamily: AppFonts.secondary,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );

  static TextStyle boldHeading({
    double fontSize = 18,
    Color? color,
    FontWeight fontWeight = FontWeight.w700,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );

  static TextStyle semiBoldHeading({
    double fontSize = 16,
    Color? color,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );

  static TextStyle mediumHeading({
    double fontSize = 15,
    Color? color,
    FontWeight fontWeight = FontWeight.w500,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );

  static TextStyle regularHeading({
    double fontSize = 14,
    Color color = AppColor.textColorLabel,
    FontWeight fontWeight = FontWeight.w400,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );

  static TextStyle lightHeading({
    double fontSize = 13,
    Color color = AppColor.textColorLabel,
    FontWeight fontWeight = FontWeight.w300,
    TextDecoration decoration = TextDecoration.none,
  }) => base(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    decoration: decoration,
  );
}
