import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';

class AppTheamData {
  static final ThemeData darkTheam = ThemeData(
    useMaterial3: true, brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColor.kBgColor,
    colorScheme: const ColorScheme.dark().copyWith(primary: AppColor.kFaBuColor, secondary: AppColor.kMintColor, surface: AppColor.kCardColor),
    appBarTheme: const AppBarTheme(backgroundColor: AppColor.kBgColor, foregroundColor: AppColor.kWhiteColor, elevation: 0, centerTitle: false, titleTextStyle: AppTextStyles.appSubTitle),
    cardTheme: CardThemeData(color: AppColor.kCardColor, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: const BorderSide(color: AppColor.kBorderColor))),
    inputDecorationTheme: InputDecorationTheme(
      filled: true, fillColor: AppColor.kCardColor,
      hintStyle: const TextStyle(color: AppColor.kMutedColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: AppColor.kBorderColor)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: AppColor.kBorderColor)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: AppColor.kFaBuColor, width: 1.5)),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: AppColor.kFaBuColor, foregroundColor: Colors.white, elevation: 4),
    checkboxTheme: CheckboxThemeData(fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? AppColor.kFaBuColor : null), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))),
    snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: AppColor.kCardColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
  );
}
