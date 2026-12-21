import 'package:flutter/material.dart';
import 'package:rep_watcher/screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const RepWatcherApp());
}

class RepWatcherApp extends StatelessWidget {
  const RepWatcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}
