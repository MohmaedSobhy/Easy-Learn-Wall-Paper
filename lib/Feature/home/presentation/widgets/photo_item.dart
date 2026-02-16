import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/home/data/model/photo_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PhotoItem extends StatelessWidget {
  final PhotoModel photo;
  const PhotoItem({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: GridTile(
        footer: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
            color: Colors.black.withOpacity(0.3),
          ),
          padding: const EdgeInsets.all(5),
          child: Text(photo.photographer!),
        ),
        child: CachedNetworkImage(
          imageUrl: photo.src!.portrait!,
          errorWidget: (context, url, error) => const Icon(Icons.error),
          imageBuilder: (context, imageProvider) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
              ),
            );
          },
        ),
      ),
    );
  }
}
