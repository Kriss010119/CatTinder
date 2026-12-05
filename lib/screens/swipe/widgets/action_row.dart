import 'package:cat_tinder/theme/app_assets.dart';
import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    required this.enabled,
    required this.onDislike,
    required this.onLike,
    required this.onDetails,
  });

  final bool enabled;
  final VoidCallback onDislike;
  final VoidCallback onLike;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _RoundButton(
          key: const Key('dislike_button'),
          label: 'Dislike',
          asset: AppAssets.fishBone,
          size: 64,
          onTap: enabled ? onDislike : null,
        ),
        const SizedBox(width: 24),
        _RoundButton(
          key: const Key('details_button'),
          label: 'Details',
          asset: AppAssets.catLogo,
          size: 82,
          filled: true,
          onTap: enabled ? onDetails : null,
        ),
        const SizedBox(width: 24),
        _RoundButton(
          key: const Key('like_button'),
          label: 'Like',
          asset: AppAssets.catLike,
          size: 64,
          onTap: enabled ? onLike : null,
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    super.key,
    required this.label,
    required this.size,
    required this.onTap,
    this.icon,
    this.asset,
    this.filled = false,
  }) : assert(icon != null || asset != null, 'Provide icon or asset');

  final String label;
  final IconData? icon;
  final String? asset;
  final double size;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    final tint = filled
        ? AppColors.buttonTextColor
        : (disabled ? AppColors.hintColor : AppColors.buttonLightTextColor);
    final childSize = size * 0.45;

    return Semantics(
      button: true,
      enabled: !disabled,
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: Material(
          color: filled ? AppColors.buttonColor : AppColors.buttonLightColor,
          shape: CircleBorder(side: BorderSide(color: AppColors.borderColor)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: size,
              height: size,
              child: Center(
                child: asset != null
                    ? ColorFiltered(
                        colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
                        child: Image.asset(
                          asset!,
                          width: childSize,
                          height: childSize,
                          excludeFromSemantics: true,
                        ),
                      )
                    : Icon(icon, size: childSize, color: tint),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
