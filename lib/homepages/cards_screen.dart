import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../files.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key, required this.player, required this.audios, required this.onPlay,});
  final Function(MyFile) onPlay;
  final AudioPlayer player;
  final List<MyFile> audios;

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  
  bool isBusy = false;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.audios.length,
      itemBuilder: (context, index) => Card(
        child: InkWell(
          onTap: () async {
            if (isBusy){
              return;
            }
            widget.onPlay(widget.audios[index]);
            setState(() {
              isBusy = true;
            });
            await widget.player.setFilePath(widget.audios[index].path);
            setState(() {
              isBusy = false;
            });
            await widget.player.play();
            
            
            

          },
          child: ListTile(
            title: Text('${index + 1}. ${widget.audios[index].name}',
          style: Theme.of(context).textTheme.bodyMedium)),
          
        ),
      ),
    );
  }
}
