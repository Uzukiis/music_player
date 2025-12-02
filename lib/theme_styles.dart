import 'package:flutter/material.dart';

final ThemeData themeData = ThemeData(
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: const Color.fromARGB(255, 255, 121, 166),
          foregroundColor: const Color.fromARGB(175, 15, 15, 15),
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(
              color: const Color.fromARGB(175, 15, 15, 15),
            
              width: 3,
            ),
        ),

        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            side: const BorderSide(
              color: Color.fromARGB(175, 15, 15, 15),
              width: 3,
            ),
            backgroundColor: const Color.fromARGB(255, 255, 121, 166),
            foregroundColor: const Color.fromARGB(255, 15, 15, 15),
            elevation: 5,
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 15, 15, 15),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pinkAccent,
          surface: const Color.fromARGB(255, 255, 170, 198),
        )
      );
