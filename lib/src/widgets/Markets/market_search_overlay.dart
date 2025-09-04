import 'package:flutter/material.dart';
import 'package:contribuable/src/widgets/Markets/hero_section_market.dart';
import 'package:contribuable/src/widgets/common/search_bar_widget.dart';

class MarketSearchOverlay extends StatelessWidget {
  final String placeholder;
  final Function(String)? onSearchChanged;
  final double? searchBottomPosition;

  const MarketSearchOverlay({
    super.key,
    this.placeholder = 'Rechercher une zone...',
    this.onSearchChanged,
    this.searchBottomPosition = 20, // Valeur par défaut réduite
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50, // Hauteur fixe pour contrôler l'espace total
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const HeroSectionMarket(),
          Positioned(
            bottom: searchBottomPosition!,
            left: 16,
            right: 16,
            child: SearchBarWidget(
              placeholder: placeholder,
              onChanged: onSearchChanged ?? (query) {
                // Logique de recherche par défaut
              },
            ),
          ),
        ],
      ),
    );
  }
}