import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/presentation/screens/home_screen.dart';

class WallPaperApp extends StatelessWidget {
  const WallPaperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
