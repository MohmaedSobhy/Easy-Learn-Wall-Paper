import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/presentation/views/home_screen_body_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: HomeScreenBodyView());
  }
}
