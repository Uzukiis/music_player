import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:music_player/homepages/cards_screen.dart';
import "../files.dart";
import 'package:just_audio/just_audio.dart';
//import "package:audioplayers/audioplayers.dart";
import "nothing_here_page.dart";


List<MyFile> addedAudios = [];
final player = AudioPlayer();



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void selectAndPlayAudio() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowMultiple: true,
    type: FileType.custom,
    allowedExtensions: ['mp3', 'wav', 'aac', 'ogg'],
  );

  if (result != null) {
    final PlatformFile pickedFile = result.files.first;
    if (pickedFile.path != null) {
      MyFile audio = MyFile(pickedFile.name, pickedFile.path!);
      print(audio);
      setState(() {
      addedAudios.add(audio);});
      debugPrint("THE RESULT:    ${addedAudios[0]}");
      await Future.delayed(Duration(milliseconds: 50));
      await player.setFilePath(pickedFile.path!);
      await player.play();
      //await player.play(DeviceFileSource(pickedFile.path!));
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed:  selectAndPlayAudio,
          child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: addedAudios.isEmpty ? const NothingHerePage() : const CardsScreen(),
      ),
              
          );
   
  }
}
