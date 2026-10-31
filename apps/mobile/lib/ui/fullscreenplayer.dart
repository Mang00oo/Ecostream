import 'package:flutter/material.dart';
import 'background.dart';
import 'seekbar.dart';
import 'dart:ui';

class FullscreenPlayer extends StatefulWidget {
  const FullscreenPlayer({super.key});
  @override
  State<FullscreenPlayer> createState() => _FullscreenPlayerState();
}

class _FullscreenPlayerState extends State<FullscreenPlayer> {
  @override
  Widget build(BuildContext context) {
    return GlobalBackground(
      child: SizedBox.expand(
        child: DraggableScrollableSheet(
          initialChildSize: 1,
          maxChildSize: 1,
          minChildSize: 0.99,
          snap: true,
          builder:  (context, scrollContainer) {
            return SingleChildScrollView(
              controller: scrollContainer,
              child: Column(
                children: [
                  SizedBox(height: PlatformDispatcher.instance.views.first.padding.top / PlatformDispatcher.instance.views.first.devicePixelRatio),
                  AppBar(
                    backgroundColor: Colors.transparent,
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Column(children: [
                    ClipRRect(
                      borderRadius: .circular(12.0),
                      child: Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH3YxIOmUXwO-OSogGqkYVANuBTrbq3vk_DsFFrxGFIg&s=10',
                        width: MediaQuery.sizeOf(context).width-50,
                        height: MediaQuery.sizeOf(context).width-50,
                        fit: .cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Flex(
                      direction: .horizontal,
                      children: [
                        const SizedBox(width: 25),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Song Title',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Artist Name',
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ]
                    ),
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: SeekBar(knobRadius: 10, knobOffset: 7,),
                    ),
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        IconButton(onPressed: () {print('pressed prev');}, icon: Icon(Icons.skip_previous_rounded), iconSize: 45,),
                        const SizedBox(width: 10),
                        IconButton.filled(onPressed: () {print('pressed play');}, icon: Icon(Icons.play_arrow_rounded), iconSize: 45,),
                        const SizedBox(width: 10),
                        IconButton(onPressed: () {print('pressed skip');}, icon: Icon(Icons.skip_next_rounded), iconSize: 45,),
                      ],
                    )
                  ],
                  ),
                ],
              ),
            );
          }
        ),
      )
    );
  }
}