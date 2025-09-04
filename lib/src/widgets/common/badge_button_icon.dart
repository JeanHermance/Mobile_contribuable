import 'package:flutter/material.dart';

class BadgeIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final int? badgeCount;
  final Color iconColor;
  final Color badgeColor;
  final Color backgroundColor;
  final double iconSize;
  final double badgeSize;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;

  const BadgeIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.badgeCount,
    this.iconColor = Colors.white,
    this.badgeColor = Colors.red,
    this.backgroundColor = const Color(0x33FFFFFF), // Colors.white.withOpacity(0.2)
    this.iconSize = 24.0,
    this.badgeSize = 20.0,
    this.padding = const EdgeInsets.all(8.0),
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              icon,
              color: iconColor,
              size: iconSize,
            ),
            // Badge avec le nombre
            if (badgeCount != null && badgeCount! > 0)
              Positioned(
                top: -8,
                right: -8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: badgeSize,
                    minHeight: badgeSize,
                  ),
                  child: Text(
                    badgeCount! > 99 ? '99+' : badgeCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}