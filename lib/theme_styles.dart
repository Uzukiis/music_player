import 'package:flutter/material.dart';


const Color pink = Color.fromARGB(255, 255, 121, 166);
const Color darkText = Color.fromARGB(255, 15, 15, 15);
const Color border =  Color.fromARGB(175, 15, 15, 15);
final ThemeData themeData = ThemeData(
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: pink,
          foregroundColor: darkText,
          elevation: 5,
          shape:  RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(
              color: border,
            
              width: 3,
            ),
        ),

        ),
        elevatedButtonTheme:  ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            side: const BorderSide(
              color: border,
              width: 3,
            ),
            backgroundColor: pink,
            foregroundColor: darkText,
            elevation: 5,
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        ),
        listTileTheme: const ListTileThemeData(
          textColor: darkText,
          iconColor: darkText,
          tileColor: pink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(
              color: border,
              width: 3,
            ),
          ),
        ),
        cardTheme: const CardThemeData(
          color: pink,
          elevation:5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(
              color: border,
              width: 3,
            ),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: darkText,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pinkAccent,
          surface: const Color.fromARGB(255, 255, 170, 198),
        )
      );
