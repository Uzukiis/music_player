import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class PlayingBar extends StatefulWidget {
  const PlayingBar({super.key, required this.songTitle, required this.player,});

  final String songTitle;
  final AudioPlayer player;

  @override
  State<PlayingBar> createState() => _PlayingBarState();
}

bool isStopped = false;

class _PlayingBarState extends State<PlayingBar> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.songTitle,
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              icon: isStopped
                  ? Icon(Icons.play_arrow, size: 35)
                  : Icon(Icons.pause, size: 35),
              onPressed: () async {
                isStopped = !isStopped;
                setState(() {
                });
                isStopped
                    ? await widget.player.stop()
                    : await widget.player.play();
              },
            ),
          ],
        ),
      ),
    );
  }
}
