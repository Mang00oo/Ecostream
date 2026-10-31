import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter/material.dart';
import '../data/datamodel.dart';
import 'playlist.dart';

class Library extends StatefulWidget {
  const Library({super.key});
  @override
  State<Library> createState() => _LibraryState();
}
class _LibraryState extends State<Library> {
  bool isLoaded = true;

  final List<Playlist> items = List.generate(
    100,
    (index) => Playlist(
      name: 'Playlist #$index',
      type: 'Playlist',
      author: 'Mang0o',
      artwork: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH3YxIOmUXwO-OSogGqkYVANuBTrbq3vk_DsFFrxGFIg&s=10'),
      id: '0',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: !isLoaded,
      enableSwitchAnimation: true,
      effect: ShimmerEffect(
        baseColor: ColorScheme.of(context).primary.withAlpha(30),
        highlightColor: ColorScheme.of(context).primary.withAlpha(80),
        duration: const Duration(seconds: 1),
      ),
      child: ListView.builder(
        itemCount: items.length,
        itemExtent: 72.0,
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 65, top: MediaQuery.of(context).padding.top),
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image(
                image: item.artwork,
                width: 50.0,
                height: 50.0,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(item.name),
            subtitle: Text('${item.type} - ${item.author}', maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () {
              Navigator.push(context, PageRouteBuilder(
                opaque: false,
                pageBuilder: (context, animation, secondaryAnimation) => FullscreenPlaylist(playlist: item,),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1.0, 0.0), // Slide in from the right
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    )),
                    child: child,
                  );
                },
              ));
            },
          );
        },
      ),
    );
  }
}
