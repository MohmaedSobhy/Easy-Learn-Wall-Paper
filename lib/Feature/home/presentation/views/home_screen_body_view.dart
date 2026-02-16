import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/presentation/controller/home_controller.dart';
import 'package:wall_paper_app/Feature/home/presentation/controller/home_state.dart';
import 'package:wall_paper_app/Feature/home/presentation/widgets/circle_loading_indictor.dart';
import 'package:wall_paper_app/Feature/home/presentation/widgets/populer_photos_grid_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreenBodyView extends StatefulWidget {
  const HomeScreenBodyView({super.key});

  @override
  State<HomeScreenBodyView> createState() => _HomeScreenBodyViewState();
}

class _HomeScreenBodyViewState extends State<HomeScreenBodyView> {
  late final HomeController homeController;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => homeController..loadingPopulerPhotos(),
      child: BlocBuilder<HomeController, HomeState>(
        builder: (context, state) {
          if (state is LoadingHomeState) {
            return const CircleLoadingIndictorWidget();
          } else if (state is SuccessHomeState) {
            return PopulerPhotosGridView(photos: state.photos);
          }
          return Center(child: Text("Failed Widget"));
        },
      ),
    );
  }

  @override
  void initState() {
    homeController = HomeController();
    super.initState();
  }

  @override
  void dispose() {
    homeController.close();
    super.dispose();
  }
}
