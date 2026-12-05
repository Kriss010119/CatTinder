import 'package:cat_tinder/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SwipeOverlay extends StatelessWidget {
  const SwipeOverlay({super.key, required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final abs = progress.abs();
    if (abs < 0.02) return const SizedBox.shrink();

    final tint = progress > 0
        ? AppColors.backgroundColor
        : AppColors.overlayColor;

    return IgnorePointer(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: ColoredBox(
          color: tint.withValues(alpha: (abs * 0.85).clamp(0.0, 0.85)),
        ),
      ),
    );
  }
}
