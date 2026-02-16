import 'package:flutter/material.dart';

class NoRouteFoundWidget extends StatelessWidget {
  const NoRouteFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("No Route found")));
  }
}
