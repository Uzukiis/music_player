import 'package:flutter/material.dart';
import 'homepages/home_page.dart';
import 'theme_styles.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: themeData, 
      home: const HomePage(),
        );
      
    
  }
}
