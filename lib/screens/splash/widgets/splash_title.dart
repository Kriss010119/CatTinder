import 'package:flutter/material.dart';

import '../../../constants/splash_constants.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SplashConstants.titleHorizontalPadding,
      ),
      child: MergeSemantics(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Cat',
              style: textTheme.headlineLarge,
              textAlign: TextAlign.start,
            ),
            Text(
              'Tinder',
              style: textTheme.headlineLarge,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }
}
