import 'package:flutter/material.dart';

ThemeData getLightTheme() {
  return
   ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light, // حدد هنا فقط
    ),
    scaffoldBackgroundColor: Colors.white,
    useMaterial3: true,
  );
}

ThemeData getDarkTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: Colors.black,
    useMaterial3: true,
  );
}

ThemeData getBlueTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightBlue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFE6F0FA),
    useMaterial3: true,
  );
}
