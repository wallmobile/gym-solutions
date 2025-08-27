import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';

import '../utils/common_widgets.dart';

class ThemeDecider {
  final ThemeData lightTheme = ThemeData(
    iconTheme: IconThemeData(color: AppColors.blackColor),
    fontFamily: AppString.font,
    useMaterial3: false,
    brightness: Brightness.light,
    primarySwatch: AppColors.primaryLightColor,
    primaryColor: AppColors.primaryLightColor,
    primaryColorLight: AppColors.whiteColor,
    scaffoldBackgroundColor: AppColors.whiteColor,
    tabBarTheme: TabBarThemeData(unselectedLabelColor: AppColors.blackColor),
    iconButtonTheme: IconButtonThemeData(style: ButtonStyle(foregroundColor: WidgetStateProperty.all<Color>(AppColors.primaryLightColor))),
    dividerColor: AppColors.greyColor.withValues(alpha:0.3),
    appBarTheme: AppBarTheme(
      elevation: 0,
      titleTextStyle: textStyle(color: AppColors.blackColor),
      iconTheme: const IconThemeData(color: Colors.black),
      backgroundColor: AppColors.whiteColor,
    ),
    textTheme: TextTheme(
      titleMedium: textStyle(color: Colors.black),
      labelSmall: textStyle(color: AppColors.blackColor),
      labelMedium: textStyle(color: AppColors.blackColor),
      bodySmall: textStyle(color: Colors.black),
    ),
    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.primaryLightColor)),
      enabledBorder: const UnderlineInputBorder(),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      selectedItemColor: AppColors.primaryLightColor,
      selectedLabelStyle: textStyle(color: AppColors.primaryLightColor),
      selectedIconTheme: IconThemeData(color: AppColors.primaryLightColor),
      unselectedIconTheme: IconThemeData(color: AppColors.blackColor),
      unselectedLabelStyle: textStyle(color: AppColors.blackColor),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
    ),
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryLightColor,
      onPrimary: Colors.white,
      secondary: AppColors.primaryLightColor,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Colors.grey[800]!,
      onSurface: AppColors.blackColor,
    ),
    cardTheme: const CardThemeData(
      color: AppColors.whiteColor,
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateColor.resolveWith((states) => AppColors.primaryLightColor),
    ),
    timePickerTheme: TimePickerThemeData(
      dialTextColor: AppColors.blackColor,
      dayPeriodTextColor: AppColors.blackColor,
      backgroundColor: AppColors.whiteColor,
      dialHandColor: AppColors.primaryLightColor,
      cancelButtonStyle: ButtonStyle(
        textStyle: WidgetStateProperty.all<TextStyle>(
          TextStyle(
            foreground: Paint()..color = AppColors.blackColor,
          ),
        ),
      ),
      confirmButtonStyle: ButtonStyle(
        textStyle: WidgetStateProperty.all<TextStyle>(
          TextStyle(
            foreground: Paint()..color = AppColors.blackColor,
          ),
        ),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      dayForegroundColor: WidgetStateProperty.all(AppColors.dayColor),
      dayStyle: textStyle(color: AppColors.blackColor),
      weekdayStyle: textStyle(color: AppColors.blackColor),
      yearStyle: textStyle(color: AppColors.blackColor),
      headerHelpStyle: textStyle(color: AppColors.blackColor),
      backgroundColor: AppColors.backColor,
      headerBackgroundColor: AppColors.primaryLightColor,
      headerHeadlineStyle: textStyle(color: AppColors.blackColor),
      headerForegroundColor: AppColors.whiteColor,
      yearForegroundColor: WidgetStateProperty.all(AppColors.blackColor),
      confirmButtonStyle: TextButton.styleFrom(foregroundColor: AppColors.primaryLightColor),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.redAccent),
      dayOverlayColor: WidgetStateProperty.resolveWith((states) {
        return AppColors.blackColor;
      }),
    ),
  );

  final ThemeData darkTheme = ThemeData(
    tabBarTheme: TabBarThemeData(
      labelStyle: textStyle(color: AppColors.whiteColor),
      labelColor: AppColors.secondaryDarkColor.withValues(alpha: .6),
      dividerColor: AppColors.secondaryDarkColor.withValues(alpha: .6),
      unselectedLabelColor: AppColors.whiteColor,
      indicatorColor: AppColors.primaryLightColor,
    ),
    fontFamily: AppString.font,
    brightness: Brightness.dark,
    useMaterial3: true,
    iconTheme: const IconThemeData(color: AppColors.whiteColor),
    scaffoldBackgroundColor: AppColors.primaryDarkColor,
    drawerTheme: DrawerThemeData(backgroundColor: AppColors.primaryDarkColor),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateColor.resolveWith((states) => AppColors.primaryLightColor),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.blackColor,
      selectedItemColor: AppColors.whiteColor,
      selectedIconTheme: const IconThemeData(color: AppColors.whiteColor),
      unselectedIconTheme: const IconThemeData(color: AppColors.whiteColor),
    ),
    dialogBackgroundColor: AppColors.secondaryDarkColor,
    primarySwatch: AppColors.primaryDarkColor,
    primaryColor: AppColors.primaryDarkColor,
    primaryColorLight: AppColors.secondaryDarkColor,
    appBarTheme: AppBarTheme(backgroundColor: AppColors.primaryDarkColor),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.resolveWith<TextStyle?>(
          (Set<WidgetState> states) {
            return textStyle(color: AppColors.whiteColor);
          },
        ),
        backgroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryDarkColor),
      ),
    ),
    cardTheme: CardThemeData(color: AppColors.secondaryDarkColor),
    buttonTheme: ButtonThemeData(buttonColor: AppColors.secondaryDarkColor),
    inputDecorationTheme: InputDecorationTheme(
        hintStyle: textStyle(color: AppColors.whiteColor),
        labelStyle: textStyle(color: AppColors.whiteColor),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryDarkColor),
        )),
    dialogTheme: DialogThemeData(backgroundColor: AppColors.secondaryDarkColor),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.secondaryDarkColor,
      textStyle: textStyle(color: AppColors.whiteColor),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.secondaryDarkColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
    ),
    timePickerTheme: TimePickerThemeData(
      dialTextColor: AppColors.whiteColor,
      dialBackgroundColor: AppColors.blackColor,
      dialHandColor: AppColors.primaryLightColor,
      dayPeriodTextColor: AppColors.whiteColor,
      hourMinuteColor: AppColors.blackColor,
      dayPeriodColor: AppColors.primaryLightColor,
      backgroundColor: AppColors.secondaryDarkColor,
      cancelButtonStyle: ButtonStyle(
        textStyle: WidgetStateProperty.all<TextStyle>(
          TextStyle(
            foreground: Paint()..color = AppColors.whiteColor,
          ),
        ),
      ),
      confirmButtonStyle: ButtonStyle(
        textStyle: WidgetStateProperty.all<TextStyle>(
          TextStyle(
            foreground: Paint()..color = AppColors.whiteColor,
          ),
        ),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      dayForegroundColor: WidgetStateProperty.all(AppColors.whiteColor),
      dayStyle: textStyle(color: AppColors.whiteColor),
      weekdayStyle: textStyle(color: AppColors.whiteColor),
      yearStyle: textStyle(color: AppColors.whiteColor),
      headerHelpStyle: textStyle(color: AppColors.whiteColor),
      backgroundColor: AppColors.blackColor,
      headerBackgroundColor: AppColors.primaryLightColor,
      headerHeadlineStyle: textStyle(color: AppColors.whiteColor),
      headerForegroundColor: AppColors.whiteColor,
      yearForegroundColor: WidgetStateProperty.all(AppColors.whiteColor),
      confirmButtonStyle: TextButton.styleFrom(foregroundColor: AppColors.primaryLightColor),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.redAccent),
      surfaceTintColor: Colors.white,
      todayForegroundColor: WidgetStateProperty.all(AppColors.whiteColor),
      dayOverlayColor: WidgetStateProperty.resolveWith((states) {
        return AppColors.whiteColor;
      }),
    ),
    dropdownMenuTheme: const DropdownMenuThemeData(
      textStyle: TextStyle(color: AppColors.whiteColor),
    ),
    textTheme: const TextTheme(
      labelLarge: TextStyle(color: Colors.white),
      titleMedium: TextStyle(color: Colors.white),
      labelMedium: TextStyle(color: AppColors.whiteColor),
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.primaryLightColor,
      selectedColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.blackColor),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    dividerColor: AppColors.greyColor.withValues(alpha: .3),
    cardColor: AppColors.secondaryDarkColor,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDarkColor,
      onPrimary: Colors.white,
      secondary: Colors.green,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Colors.black87,
      onSurface: AppColors.whiteColor,
    ),
  );
}
