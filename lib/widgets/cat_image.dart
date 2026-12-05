import 'dart:ui' show ImageFilter;

import 'package:cat_tinder/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CatImage extends StatefulWidget {
  const CatImage({super.key, required this.url});

  final String url;

  @override
  State<CatImage> createState() => _CatImageState();
}

class _CatImageState extends State<CatImage> {
  int _attempt = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.surfaceColor),
        ClipRect(
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(
              sigmaX: 24,
              sigmaY: 24,
              tileMode: TileMode.clamp,
            ),
            child: Image.network(
              widget.url,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        ),
        ColoredBox(color: Colors.black.withValues(alpha: 0.06)),
        Image.network(
          widget.url,
          key: ValueKey('${widget.url}#$_attempt'),
          fit: BoxFit.contain,
          loadingBuilder: (_, child, progress) => progress == null
              ? child
              : const Center(
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                ),
          errorBuilder: (_, _, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.broken_image_outlined,
                  size: 44,
                  color: AppColors.hintColor,
                ),
                const SizedBox(height: 8),
                const Text(
                  "Couldn't load photo",
                  style: TextStyle(color: AppColors.hintColor),
                ),
                TextButton.icon(
                  onPressed: () => setState(() => _attempt++),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
