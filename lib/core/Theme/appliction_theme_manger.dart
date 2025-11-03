import 'dart:ui';

import 'package:flutter/material.dart';

class ApplictionThemeManger {
  static const PrimaryColor = Color(0xFFB7935F);
  static ThemeData lightTheme = ThemeData(
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          titleTextStyle: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFF242424),
            fontFamily: "El_Messiri",
          )),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          backgroundColor: PrimaryColor,
          selectedIconTheme: IconThemeData(color: Color(0xFF707070), size: 30),
          selectedItemColor: Color(0xFF707070),
          selectedLabelStyle: TextStyle(
            fontFamily: "El_Messiri",
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          unselectedIconTheme: IconThemeData(color: Color(0xFFFFFFFF)),
          unselectedItemColor: Color(0xFFFFFFFF),
          unselectedLabelStyle: TextStyle(
            fontFamily: "El_Messiri",
            fontSize: 10,
            fontWeight: FontWeight.w400,
          )));
}
