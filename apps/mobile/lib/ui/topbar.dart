import 'package:flutter/material.dart';
import 'dart:ui';

class Topbar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  const Topbar({super.key, required this.title});
  @override
  State<Topbar> createState() => _TopbarState();
  @override
  Size get preferredSize => const Size.fromHeight(40);
}
class _TopbarState extends State<Topbar> {
  int page = 0;
  @override
  Widget build(BuildContext context) {
    return ClipRect( 
      child: BackdropFilter( 
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: AppBar(
          title: Text(widget.title, textAlign: TextAlign.left,),
          toolbarHeight: 40,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: Icon(Icons.person),
            onPressed: () {print("User pressed");},
          ),
          titleSpacing: 0,
        )
      )
    );
  }
}