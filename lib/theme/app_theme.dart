import 'package:cat_tinder/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    canvasColor: AppColors.backgroundColor,
    secondaryHeaderColor: AppColors.headerColor,
    dividerColor: AppColors.borderColor,
    colorScheme: ColorScheme.light(
      primary: AppColors.primaryColor,
      onPrimary: AppColors.onPrimaryColor,
      secondary: AppColors.secondaryColor,
      surface: AppColors.surfaceColor,
      onSurface: AppColors.headerColor,
      outline: AppColors.borderColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundColor,
      foregroundColor: AppColors.headerColor,
      elevation: 0,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        foregroundColor: const WidgetStatePropertyAll(
          AppColors.buttonTextColor,
        ),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return AppColors.buttonActiveColor;
          }
          if (states.contains(WidgetState.hovered)) {
            return AppColors.buttonHoveredColor;
          }
          return AppColors.buttonColor;
        }),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surfaceColor,
      indicatorColor: AppColors.navActiveColor.withValues(alpha: 0.15),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: isSelected
              ? AppColors.navActiveColor
              : AppColors.navInactiveColor,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        return TextStyle(
          color: isSelected
              ? AppColors.navActiveColor
              : AppColors.navInactiveColor,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontSize: 12,
        );
      }),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Caveat',
        fontSize: 64,
        fontWeight: FontWeight.w700,
        height: 0.95,
        color: AppColors.onDarkColor,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.headerColor,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.bodyTextColor),
      bodySmall: TextStyle(fontSize: 12, color: AppColors.hintColor),
    ),
  );
}
