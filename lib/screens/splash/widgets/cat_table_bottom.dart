import 'package:flutter/material.dart';

import '../../../theme/app_assets.dart';
import '../../../theme/app_colors.dart';
import '../../../constants/splash_constants.dart';

class CatBackBottom extends StatelessWidget {
  final double bottomHeight;
  final Widget startButton;

  const CatBackBottom({
    super.key,
    required this.bottomHeight,
    required this.startButton,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: SplashConstants.catAspect,
          child: Image.asset(
            AppAssets.catBack,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            excludeFromSemantics: true,
          ),
        ),

        SizedBox(
          height: SplashConstants.extraTableHeight + bottomHeight,
          child: Stack(
            children: [
              const Positioned.fill(
                child: ColoredBox(color: AppColors.onPrimaryColor),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 0),
                  child: startButton,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
