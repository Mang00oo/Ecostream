import 'package:flutter/material.dart';

class Song {
  final String name;
  final String artist;
  final String id;
  final String type;
  const Song({
    required this.name,
    required this.artist,
    required this.id,
    required this.type,
  });
}

class Playlist {
  final String name;
  final String type;
  final ImageProvider artwork;
  final String author;
  final String id;
  Playlist({
    required this.name, 
    required this.type,
    required this.artwork, 
    required this.author,
    required this.id,
  });
}