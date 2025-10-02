import 'package:check_in_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String backIconAsset;
  final VoidCallback? onBackTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? iconSize;

  const CustomAppBar({
    super.key,
    required this.backIconAsset,
    this.onBackTap,
    this.backgroundColor,
    this.iconColor,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: backgroundColor ?? AppColors.dark,
        height: preferredSize.height,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: onBackTap ?? () => Navigator.of(context).pop(),
            icon: SvgPicture.asset(
              backIconAsset,
              width: iconSize ?? 20,
              height: iconSize ?? 20,
              colorFilter: ColorFilter.mode(
                iconColor ?? AppColors.light,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
