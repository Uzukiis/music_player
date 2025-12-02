import 'package:flutter/material.dart';
import 'package:music_player/homepages/home_page.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: addedAudios.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            title: Text('Audio File ${index + 1}'),
          ),
        ),
        
      ),
    );
  }
}