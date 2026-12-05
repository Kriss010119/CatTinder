import 'package:cat_tinder/models/cat.dart';
import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_assets.dart';
import 'package:cat_tinder/theme/app_colors.dart';
import 'package:cat_tinder/widgets/cat_image.dart';
import 'package:cat_tinder/widgets/cat_info_sheet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LikedScreen extends StatelessWidget {
  const LikedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final liked = context.watch<CatController>().likes;

    if (liked.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  AppColors.hintColor,
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  AppAssets.catLike,
                  width: 56,
                  height: 56,
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'No liked cats yet.\nSwipe right to add some!',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.hintColor, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: liked.length,
      itemBuilder: (_, i) => _LikedTile(cat: liked[i]),
    );
  }
}

class _LikedTile extends StatelessWidget {
  const _LikedTile({required this.cat});

  final Cat cat;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: ValueKey('liked_${cat.id}'),
      onTap: () => showCatInfoSheet(context, cat),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CatImage(url: cat.imageUrl),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0xB3000000)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 24, 12, 10),
                  child: Text(
                    cat.breed.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: Material(
                color: Colors.black45,
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: 'Remove from favorites',
                  icon: ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                    child: Image.asset(
                      AppAssets.catLike,
                      width: 22,
                      height: 22,
                      excludeFromSemantics: true,
                    ),
                  ),
                  onPressed: () => context.read<CatController>().unlike(cat),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
