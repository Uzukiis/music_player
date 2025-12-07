import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../files.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key, required this.player, required this.audios});
  final AudioPlayer player;
  final List<MyFile> audios;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: audios.length,
      itemBuilder: (context, index) => Card(
        child: InkWell(
          onTap: () async {
            await player.setFilePath(audios[index].path);
            await player.play();
          },
          child: ListTile(
            title: Text('${index + 1}. ${audios[index].name}',
          style: Theme.of(context).textTheme.bodyMedium)),
          
        ),
      ),
    );
  }
}
