import 'dart:ui';
import 'package:flutter/material.dart';
import '../logic/now_playing_controller.dart';

class GlobalBackground extends StatelessWidget {
  final Widget child;

  const GlobalBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: ValueListenableBuilder<ImageProvider>(
              valueListenable: NowPlayingController.currentArtwork,
              builder: (context, imagePath, _) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  switchInCurve: Curves.easeIn,
                  switchOutCurve: Curves.easeOut,
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: Image(
                    image: imagePath,
                    key: ValueKey<String>(imagePath.toString()), 
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint("Failed to load background image: $error");
                      return Container(
                        color: Colors.grey[900],
                        child: const Center(
                          child: Icon(Icons.broken_image, color: Colors.white24, size: 40),
                        ),
                      );
                    },
                    
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.black12,
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                  )

                );
              },
            ),
          ),
          
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
                child: Container(
                  color: Colors.black.withAlpha(30), // Smooth vintage tint
                ),
              ),
            ),
          ),
          
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}
