import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../constants/splash_constants.dart';

class StartButton extends StatelessWidget {
  final VoidCallback onPressed;

  const StartButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.chipColor,
        foregroundColor: AppColors.buttonLightTextColor,
        fixedSize: SplashConstants.buttonSize,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SplashConstants.buttonRadius),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: SplashConstants.buttonHorizontalPadding,
        ),
        textStyle: const TextStyle(
          fontSize: SplashConstants.buttonFontSize,
          fontWeight: SplashConstants.buttonFontWeight,
        ),
      ),
      onPressed: onPressed,
      child: const Text('Start'),
    );
  }
}
