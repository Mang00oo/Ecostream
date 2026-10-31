import 'package:ecostream/logic/now_playing_controller.dart';
import 'package:flutter/material.dart';
import 'ui/background.dart';
import 'ui/miniplayer.dart';
import 'ui/topbar.dart';
import 'dart:ui';

import 'data/requests.dart';

import 'ui/library.dart';

void main() {
  runApp(const MainApp());
  configureDio();
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}
class _MainAppState extends State<MainApp> {
  ColorScheme? _dynamicColorScheme;

  @override
  void initState() {
    super.initState();
    _generateTheme(NowPlayingController.currentArtwork.value);
    NowPlayingController.currentArtwork.addListener(_onImageChanged);
  }

  @override
  void dispose() {
    NowPlayingController.currentArtwork.removeListener(_onImageChanged);
    super.dispose();
  }
  void _onImageChanged() {
    _generateTheme(NowPlayingController.currentArtwork.value);
  }

  Future<void> _generateTheme(ImageProvider image) async {
    try {
      final colorScheme = await ColorScheme.fromImageProvider(provider: image, brightness: .dark);
      setState(()=> _dynamicColorScheme = colorScheme);
    } catch (e) {
      debugPrint('Error building color scheme!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final secondaryAnimation = ModalRoute.of(context)?.secondaryAnimation;
    return MaterialApp(
      title: 'Ecostream',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: _dynamicColorScheme,
      ),
      builder: (context, child) {
        return GlobalBackground(child: child ?? const SizedBox.shrink());
      },
      home: Scaffold(
        backgroundColor: Colors.transparent, // Keeps the MaterialApp background visible
        body: secondaryAnimation != null
          ? AnimatedBuilder(
              animation: secondaryAnimation,
              builder: (context, child) {
                // Smoothly fades out the home content as the new page slides over
                return Opacity(
                  opacity: 1.0 - secondaryAnimation.value, 
                  child: child,
                );
              },
              child: const Tabs(), // Put your home text/buttons here
            )
          : const Tabs(),
      ),
    );
  }
}

class Tabs extends StatefulWidget {
  const Tabs({super.key});

  @override
  State<Tabs> createState() => _TabsState();
}
class _TabsState extends State<Tabs> {
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: Topbar(
        title: switch (_currentPageIndex) {
          0 => "Home",
          1 => "Search",
          2 => "Library",
          _ => ""
        }
      ),
      body: Stack(
        children: [ 
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPageIndex = index;
              });
            },
            children: const [
              Center(child: Text('Home screen')),
              Center(child: Text('Search Screen')),
              Library(),
            ],
          ),
          MiniPlayer(),
        ] 
      ),
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: Colors.black.withAlpha(30),
            ),
            child: NavigationBar(
              height: 55.0,
              onDestinationSelected: (int index) {
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutExpo,
                );
              },
              selectedIndex: _currentPageIndex,
              labelBehavior: .onlyShowSelected,
              backgroundColor: Colors.black.withAlpha(60),
              indicatorColor: Colors.transparent,
              elevation: 0,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
                NavigationDestination(icon: Icon(Icons.library_music_outlined), label: 'Library'),
              ],
            ),
          ),
        ),
      )
    );
  }
}