import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/data/model/photo_model.dart';
import 'package:wall_paper_app/Feature/home/presentation/widgets/photo_item.dart';

class PopulerPhotosGridView extends StatelessWidget {
  final List<PhotoModel> photos;
  const PopulerPhotosGridView({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 2,
        mainAxisSpacing: 5,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            // navigation name detials
            // download Image
          },
          child: PhotoItem(photo: photos[index]),
        );
      },
    );
  }
}
