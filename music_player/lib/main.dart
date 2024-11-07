import 'package:flutter/material.dart';
import 'package:music_player/maincore/config/theme/app_theme.dart';
import 'package:music_player/mainfile/splash/pages/splashscreen.dart';

void main() async{
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.LightTheme,
      debugShowCheckedModeBanner: false,
      home: const Splashscreen()
    );
  }
}
