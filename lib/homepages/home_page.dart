import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_player/homepages/cards_screen.dart';
import "../files.dart";
import 'package:just_audio/just_audio.dart';
//import "package:audioplayers/audioplayers.dart";
import "nothing_here_page.dart";
import '../components/playing_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Box thisbox = Hive.box('box');

  MyFile? currentlyPlaying;

  bool _isPickingFiles = false;
  final List<MyFile> _addedAudios = [];
  final _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _selectAudio() async {
try {
    setState(() {
      _isPickingFiles = true;
    });
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'aac', 'ogg'],
    );

    if (result != null) {
      final PlatformFile pickedFile = result.files.first;
      if (pickedFile.path != null) {
        MyFile audio = MyFile(pickedFile.name, pickedFile.path!);
        if (_addedAudios.any((element) => element.name == audio.name)) {
          debugPrint("\n\n\nFILE ALREADY ADDED:    ${audio.name}\n\n\n");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text("File already added: ${audio.name}"),
            ),
          );
        } else {
          setState(() {
            _addedAudios.add(audio);
          });
            thisbox.put('addedAudios', _addedAudios);
            debugPrint("\n\n\nBOX CONTENTS:    ${thisbox.get('addedAudios')[0].name}\n\n\n");
        }
        debugPrint("\n\n\nTHE RESULT:    ${audio.name}\n\n\n");
      }
    }
  }
  catch (e) {
    debugPrint("\n\n\nERROR PICKING FILE:    $e\n\n\n");
   } finally {
    setState(() {
      _isPickingFiles = false;
    });
   }}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsetsGeometry.only(bottom: 50),
        child: FloatingActionButton(
          onPressed: _isPickingFiles ? null : _selectAudio,
          child: const Icon(Icons.add),
        ),
      ),
      body: SafeArea(
        child: _addedAudios.isEmpty
            ? NothingHerePage(onAddFiles: _selectAudio)
            : CardsScreen(player: _player, audios: _addedAudios, onPlay: (MyFile file) {
                setState(() {
                  currentlyPlaying = file;
                });
              },),
      ),
      bottomSheet: PlayingBar(
        songTitle: currentlyPlaying != null ? currentlyPlaying!.name : "No song playing",
        player: _player,
      ),
      
    );
  }
}
