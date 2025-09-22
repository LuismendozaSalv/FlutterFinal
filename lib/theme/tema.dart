import 'package:flutter/material.dart';

final miTema = ThemeData.light().copyWith(
    primaryColor: Colors.green,
    primaryColorLight: Colors.lightGreen,
    primaryColorDark: Colors.green,
    navigationBarTheme: NavigationBarThemeData().copyWith(
      backgroundColor: Colors.lightGreen,
    ),
    primaryTextTheme: TextTheme().copyWith(
        titleLarge: const TextStyle(
            color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        bodyLarge: const TextStyle(color: Colors.grey, fontSize: 16),
        bodyMedium: const TextStyle(color: Colors.grey, fontSize: 14)));
