import 'package:flutter/material.dart';
import 'package:wall_paper_app/core/api/dio_services.dart';
import 'package:wall_paper_app/core/services/get_it_services.dart';
import 'package:wall_paper_app/wall_paper_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GetItServices.Setup();
  await Future.wait([DioService.init()]);
  runApp(const WallPaperApp());
}
