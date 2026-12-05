import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_assets.dart';
import 'package:cat_tinder/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final likes = context.watch<CatController>().likesCount;

    return AppBar(
      centerTitle: true,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text('Cat Tinder'),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Semantics(
            label: 'Likes: $likes',
            excludeSemantics: true,
            child: Container(
              key: const Key('likes_counter'),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppAssets.catLike,
                    width: 18,
                    height: 18,
                    excludeFromSemantics: true,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$likes',
                    key: const Key('likes_count_text'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.bodyTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
