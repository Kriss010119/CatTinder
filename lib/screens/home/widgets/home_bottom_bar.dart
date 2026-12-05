import 'package:cat_tinder/widgets/nav_icon.dart';
import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const HomeBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final hasLikes = context.watch<CatController>().likesCount > 0;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: NavigationBar(
        key: const Key('tab_bar'),
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        destinations: [
          const NavigationDestination(
            icon: NavIcon(asset: AppAssets.catBreed),
            selectedIcon: NavIcon(asset: AppAssets.catBreed, selected: true),
            label: 'Breeds',
          ),
          const NavigationDestination(
            icon: NavIcon(asset: AppAssets.catLogo),
            selectedIcon: NavIcon(asset: AppAssets.catLogo, selected: true),
            label: 'Home',
          ),
          NavigationDestination(
            icon: hasLikes
                ? const NavIcon(asset: AppAssets.catLike)
                : const Icon(Icons.star_border_rounded),
            selectedIcon: hasLikes
                ? const NavIcon(asset: AppAssets.catLike, selected: true)
                : const Icon(Icons.star_rounded),
            label: 'Liked',
          ),
        ],
      ),
    );
  }
}
