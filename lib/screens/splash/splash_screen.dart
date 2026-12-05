import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../constants/splash_constants.dart';
import 'widgets/cat_table_bottom.dart';
import 'widgets/paw_background.dart';
import 'widgets/splash_title.dart';
import 'widgets/start_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void _onStartPressed(BuildContext context) {
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bottomHeight = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.splashBackgroundColor,
      body: Stack(
        children: [
          const Positioned.fill(child: PawBackground()),

          Positioned(
            top: size.height * SplashConstants.titleTopFraction,
            left: 0,
            right: 0,
            child: const Center(
              child: FittedBox(fit: BoxFit.scaleDown, child: SplashTitle()),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 30,
            child: CatBackBottom(
              bottomHeight: bottomHeight,
              startButton: StartButton(
                onPressed: () => _onStartPressed(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
