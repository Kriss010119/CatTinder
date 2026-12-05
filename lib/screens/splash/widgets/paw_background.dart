import 'package:flutter/material.dart';

import '../../../theme/app_assets.dart';
import '../../../constants/splash_constants.dart';
import '../models/paw_spec.dart';

class PawBackground extends StatelessWidget {
  final List<PawSpec> paws;

  const PawBackground({super.key, this.paws = PawSpec.defaultSet});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Stack(
      children: [
        for (final paw in paws)
          Positioned(
            left: size.width * paw.x,
            top: size.height * paw.y,
            child: Image.asset(
              AppAssets.pawDark,
              width: paw.size,
              opacity: const AlwaysStoppedAnimation<double>(
                SplashConstants.pawOpacity,
              ),
              excludeFromSemantics: true,
              filterQuality: FilterQuality.low,
            ),
          ),
      ],
    );
  }
}
