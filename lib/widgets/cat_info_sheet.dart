import 'package:cat_tinder/models/cat.dart';
import 'package:cat_tinder/widgets/breed_details.dart';
import 'package:cat_tinder/widgets/cat_image.dart';
import 'package:cat_tinder/widgets/info_sheet.dart';
import 'package:flutter/material.dart';

Future<void> showCatInfoSheet(BuildContext context, Cat cat) {
  return showInfoSheet(
    context,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: CatImage(url: cat.imageUrl),
          ),
        ),
        const SizedBox(height: 20),
        BreedDetails(breed: cat.breed),
      ],
    ),
  );
}
