import 'package:cat_tinder/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

class NavIcon extends StatelessWidget {
  const NavIcon({super.key, required this.asset, this.selected = false});

  final String asset;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.navActiveColor
        : AppColors.navInactiveColor;
    return ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: Image.asset(
        asset,
        width: 24,
        height: 24,
        excludeFromSemantics: true,
      ),
    );
  }
}
