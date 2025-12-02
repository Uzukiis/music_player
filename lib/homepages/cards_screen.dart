import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_player/homepages/home_page.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: addedAudios.length,
        itemBuilder: (context, index) => Card(
          child: InkWell(
            onTap: () async{
              await Future.delayed(Duration(milliseconds: 50));
              await player.setFilePath(addedAudios[index].path);
              await player.play();
            },
            child: ListTile(
              title: Text('${index + 1}. ${addedAudios[index].name}'),
            ),
          ),
        ),
        
      ),
    );
  }
}