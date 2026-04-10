import 'package:flutter/material.dart';

class Song {
  final String title;
  final String artist;
  final String imagePath;
  final Color c1;
  final Color c2;

  const Song({
    required this.title,
    required this.artist,
    required this.imagePath,
    required this.c1,
    required this.c2,
  });
}

class Playlist {
  final String title;
  final String genre;
  final String imagePath;
  final Color c1;
  final Color c2;

  const Playlist({
    required this.title,
    required this.genre,
    required this.imagePath,
    required this.c1,
    required this.c2,
  });
}
