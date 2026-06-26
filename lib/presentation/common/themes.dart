import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Themes {
  static final TextTheme _lightTextTheme = TextTheme(
    displayLarge: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 57.sp, fontWeight: FontWeight.normal),
    displayMedium: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 45.sp, fontWeight: FontWeight.normal),
    displaySmall: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 36.sp, fontWeight: FontWeight.normal),
    headlineLarge: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 32.sp, fontWeight: FontWeight.normal),
    headlineMedium: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 28.sp, fontWeight: FontWeight.normal),
    headlineSmall: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 24.sp, fontWeight: FontWeight.normal),
    titleLarge:
        TextStyle(fontFamily: "Manrope", color: lightTextColor, fontSize: 22.sp, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.bold),
    titleSmall: TextStyle(
        fontFamily: "Manrope", color: lightTitleColor, fontSize: 14.0.sp, fontWeight: FontWeight.bold),
    labelLarge: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.normal),
    labelMedium: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 12.0.sp, fontWeight: FontWeight.bold),
    labelSmall: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 11.0.sp, fontWeight: FontWeight.normal),
    bodyLarge: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.normal),
    bodyMedium: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.normal),
    bodySmall: TextStyle(
        fontFamily: "Manrope", color: lightTextColor, fontSize: 12.0.sp, fontWeight: FontWeight.normal),
  );

  static final TextTheme _darkTextTheme = TextTheme(
    displayLarge: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 57.sp, fontWeight: FontWeight.normal),
    displayMedium: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 45.sp, fontWeight: FontWeight.normal),
    displaySmall: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 36.sp, fontWeight: FontWeight.normal),
    headlineLarge: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 32.sp, fontWeight: FontWeight.normal),
    headlineMedium: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 28.sp, fontWeight: FontWeight.normal),
    headlineSmall: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 24.sp, fontWeight: FontWeight.normal),
    titleLarge:
        TextStyle(fontFamily: "Manrope", color: darkTextColor, fontSize: 22.sp, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.bold),
    titleSmall: TextStyle(
        fontFamily: "Manrope", color: darkTitleColor, fontSize: 14.0.sp, fontWeight: FontWeight.bold),
    labelLarge: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.bold),
    labelMedium: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 12.0.sp, fontWeight: FontWeight.bold),
    labelSmall: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 11.sp, fontWeight: FontWeight.normal),
    bodyLarge: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.normal),
    bodyMedium: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 14.0.sp, fontWeight: FontWeight.normal),
    bodySmall: TextStyle(
        fontFamily: "Manrope", color: darkTextColor, fontSize: 12.0.sp, fontWeight: FontWeight.normal),
  );

  ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: darkScaffoldBackground),
    primaryColor: darkPrimary,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkScaffoldBackground,
    textTheme: _darkTextTheme,
    iconTheme: IconThemeData(color: darkPrimaryIconColor),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkFillBackground,
      errorBorder: OutlineInputBorder(
        gapPadding: 0,
        borderSide: BorderSide(
          color: darkFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      focusedErrorBorder: OutlineInputBorder(
        gapPadding: 0,
        borderSide: BorderSide(
          color: darkFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(
          color: darkFillBackground, // Border color (#E1ECFC)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: darkFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: darkFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: darkFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      hintStyle: _darkTextTheme.bodyMedium,
      labelStyle: _darkTextTheme.bodyMedium,
      isDense: true,
      contentPadding: const EdgeInsets.only(top: 15, bottom: 15, left: 10, right: 10),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: darkFillBackground,
      circularTrackColor: darkFillBackground,
      linearTrackColor: darkFillBackground,
    ),
    // colorScheme: ColorScheme(background: darkFillBackground)
  );

  ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: lightScaffoldBackground),
    primaryColor: lightPrimary,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightScaffoldBackground,
    textTheme: _lightTextTheme,
    iconTheme: IconThemeData(color: lightPrimaryIconColor),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightFillBackground,
      errorBorder: OutlineInputBorder(
        gapPadding: 0,
        borderSide: BorderSide(
          color: lightWarningTextColor, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(16.0), // Border radius
      ),
      focusedErrorBorder: OutlineInputBorder(
        gapPadding: 0,
        borderSide: BorderSide(
          color: lightWarningTextColor, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(12.0), // Border radius
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(
          color: lightFillBackground, // Border color (#E1ECFC)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(16.0), // Border radius
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: lightFillBackground, // Focused border color (#181636)
          width: 1.0, // Border width
        ),
        borderRadius: BorderRadius.circular(16.0), // Border radius
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: lightFillBackground, // Focused border color (#181636)
          width: 0, // Border width
        ),
        borderRadius: BorderRadius.circular(16.0), // Border radius
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: lightFillBackground, // Focused border color (#181636)
          width: 0.0, // Border width
        ),
        borderRadius: BorderRadius.circular(16.0), // Border radius
      ),
      hintStyle: _lightTextTheme.bodyMedium,
      labelStyle: _lightTextTheme.bodyMedium,
      isDense: true,
      contentPadding: EdgeInsets.zero,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: lightFillBackground,
      circularTrackColor: lightFillBackground,
      linearTrackColor: lightFillBackground,
    ),
    // colorScheme: ColorScheme(background: lightFillBackground,)
  );
}

bool isDarkMode() {
  if (Theme.of(NavigationService.navigatorKey.currentState!.context).brightness == Brightness.dark) {
    return true;
  } else {
    return false;
  }
}

Color setColor({required Color light, required Color dark}) {
  if (Theme.of(NavigationService.navigatorKey.currentState!.context).brightness == Brightness.dark) {
    return dark;
  } else {
    return light;
  }
}

TextTheme textTheme() {
  return Theme.of(NavigationService.navigatorKey.currentState!.context).textTheme;
}
