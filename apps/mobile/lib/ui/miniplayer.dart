import 'package:flutter/material.dart';
import 'fullscreenplayer.dart';
import 'seekbar.dart';
import 'dart:ui';

import '../data/auth.dart';

class MiniPlayer extends StatefulWidget {
  const MiniPlayer({super.key});
  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}
class _MiniPlayerState extends State<MiniPlayer> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 5 + MediaQuery.of(context).padding.bottom,
      left: 5,
      height: 60,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width - (5*2),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Material(
              borderRadius: BorderRadius.circular(12.0),
              clipBehavior: .antiAlias,
              type: .transparency,
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context, 
                    useSafeArea: false,
                    isScrollControlled: true,
                    builder: (BuildContext context) {
                      return FullscreenPlayer();
                    },
                  );
                },
                borderRadius: BorderRadius.circular(12.0),
                child: Ink(
                  color: Colors.black.withAlpha(60),
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 0, 
                        width: MediaQuery.of(context).size.width,
                        child: SeekBar(knobRadius: 8, knobOffset: 8,)
                      ),
                      Row(
                        children: [
                          const SizedBox(width: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.network(
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH3YxIOmUXwO-OSogGqkYVANuBTrbq3vk_DsFFrxGFIg&s=10',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Song Title',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Artist Name',
                                  style: TextStyle(color: Colors.grey, fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
              
                          const SizedBox(width: 12),
                
                          IconButton(
                            icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 30),
                            onPressed: () {},
                          ),
              
                          const SizedBox(width: 12),
                        ],
                      ),
                    ]
                  )
                )
              ),
            )
          )
        )
      )
    );
  }
}