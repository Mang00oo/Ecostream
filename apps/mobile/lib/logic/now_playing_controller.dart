import 'package:flutter/material.dart';
import '../data/datamodel.dart';

class NowPlayingController {
  static final ValueNotifier<ImageProvider> currentArtwork = ValueNotifier<ImageProvider>(
    const NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH3YxIOmUXwO-OSogGqkYVANuBTrbq3vk_DsFFrxGFIg&s=10')
  );
  static final ValueNotifier<Song> currentSong = ValueNotifier<Song>(
    Song(name: "Breathe Deeper", artist: "Tame Impala", id: "test", type: "placeholder")
  );
  static void changeArtwork(String newPath) {
    currentArtwork.value = NetworkImage(newPath);
  }
  static void changeCurrentSong(Song song) {
    currentSong.value = song;
  }
}