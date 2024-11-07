import 'package:flutter/material.dart';
import 'package:music_player/maincore/config/theme/app_colors.dart';

class AppTheme {
  
  static final LightTheme = ThemeData(
    primaryColor: const Color.fromARGB(246, 56, 182, 255),
    brightness: Brightness.light,
    fontFamily: 'Satoshi',
    scaffoldBackgroundColor: AppColors.lightBackground,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 56, 182, 255),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        )
      )
    )
  );



  static final DarkTheme = ThemeData(
    primaryColor: const Color.fromARGB(255, 56, 182, 255),
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Satoshi',
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 56, 182, 255),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        )
      )
    )
  );
}