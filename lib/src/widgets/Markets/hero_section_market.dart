import 'package:contribuable/src/widgets/common/badge_button_icon.dart';
import 'package:flutter/material.dart';

class HeroSectionMarket extends StatelessWidget {
  final int? cartItemCount;
  final VoidCallback? onCartTap;
  
  const HeroSectionMarket({
    super.key,
    this.cartItemCount,
    this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 100,
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Icône panier avec badge utilisant le composant réutilisable
          BadgeIconButton(
            icon: Icons.shopping_cart_outlined,
            badgeCount: cartItemCount,
            onTap: onCartTap,
          ),
        ],
      ),
    );
  }
}