import 'package:cat_tinder/screens/breeds/breeds_screen.dart';
import 'package:cat_tinder/screens/liked/liked_screen.dart';
import 'package:cat_tinder/screens/swipe/swipe_screen.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: index,
      children: const [BreedsScreen(), SwipeScreen(), LikedScreen()],
    );
  }
}
