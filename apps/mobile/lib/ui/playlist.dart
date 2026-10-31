import 'package:flutter/material.dart';
import '../data/datamodel.dart';
class FullscreenPlaylist extends StatelessWidget {
  FullscreenPlaylist({super.key, required this.playlist});

  final Playlist playlist;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Row(
              children: [
                const SizedBox(width: 25),
                ClipRRect(
                  borderRadius: .circular(12.0),
                  child: Image(
                    image: playlist.artwork,
                    width: MediaQuery.sizeOf(context).width/2-50,
                    height: MediaQuery.sizeOf(context).width/2-50,
                    fit: .cover
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  children: [
                    Text(playlist.name),
                    Text(playlist.author),
                  ],
                )
              ],
            )
          ],
        ),
      )
    );
  }
}