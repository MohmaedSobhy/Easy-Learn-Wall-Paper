import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/presentation/screens/home_screen.dart';
import 'package:wall_paper_app/Feature/welcom/presentation/screens/welcome_screen.dart';
import 'package:wall_paper_app/core/widgets/no_route_found_widget.dart';

abstract class AppRoute {
  static const String welcome = "/Welcome";
  static const String home = "/Home";

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcome:
        return MaterialPageRoute(
          builder: (context) {
            return WelcomeScreen();
          },
        );
      case home:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        );
    }
    return MaterialPageRoute(
      builder: (context) {
        return NoRouteFoundWidget();
      },
    );
  }
}
