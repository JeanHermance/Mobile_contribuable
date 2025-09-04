import 'package:contribuable/src/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:contribuable/src/widgets/Markets/market_search_overlay.dart';
import 'package:contribuable/src/widgets/common/animated_cart_button.dart';
import 'package:contribuable/src/widgets/common/gradient_header.dart';
import 'package:contribuable/src/widgets/Markets/price_selector.dart';
import 'package:contribuable/src/widgets/Markets/boxes_list.dart';
import 'package:contribuable/src/data/zone_data.dart';

class MarketTab extends StatefulWidget {
  const MarketTab({super.key});

  @override
  State<MarketTab> createState() => _MarketTabState();
}

class _MarketTabState extends State<MarketTab> {
  int cartItemCount = 0;
  String searchQuery = '';
  int? selectedPrice;
  List<double> globalPrices = [];
  
  // Liste pour stocker les items réellement sélectionnés
  List<Map<String, dynamic>> selectedItems = [];

  @override
  void initState() {
    super.initState();
    _initializePrices();
  }

  void _initializePrices() {
    final zones = ZonesData.getZoneStats();
    final allPrices = zones.expand((z) => z.prixPlaces).toSet().toList();
    allPrices.sort();
    globalPrices = allPrices;

    if (globalPrices.isNotEmpty) {
      selectedPrice = globalPrices.first.toInt();
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        final zones = ZonesData.getZoneStats();
        final allPrices = zones.expand((z) => z.prixPlaces).toSet().toList();
        allPrices.sort();
        globalPrices = allPrices;
        selectedPrice = globalPrices.isNotEmpty ? globalPrices.first.toInt() : null;
      }
    });
  }

  void _onPriceSelected(int price) {
    setState(() {
      selectedPrice = price;
    });
  }

  List<double> _getAvailablePrices() {
    if (searchQuery.isEmpty) return globalPrices;
    final zones = ZonesData.getZoneStats();
    final queryLower = searchQuery.toLowerCase();
    final isNumericSearch = int.tryParse(searchQuery) != null;
    final matchingPrices = <double>{};

    for (var zone in zones) {
      final zoneMatches = zone.nomZone.toLowerCase().contains(queryLower);
      if (zoneMatches) matchingPrices.addAll(zone.prixPlaces);

      if (isNumericSearch) {
        for (var prix in zone.prixPlaces) {
          final boxes = zone.boxDisponibles[prix] ?? [];
          if (boxes.any((b) => b.toString() == searchQuery)) matchingPrices.add(prix);
        }
      }
    }

    if (matchingPrices.isEmpty) return globalPrices;
    final sortedPrices = matchingPrices.toList();
    sortedPrices.sort();
    return sortedPrices;
  }

  List<Map<String, dynamic>> _getFilteredBoxes() {
    final boxesList = <Map<String, dynamic>>[];
    if (selectedPrice == null) return boxesList;

    final zones = ZonesData.getZoneStats();
    for (var z in zones) {
      final boxes = z.boxDisponibles[selectedPrice!.toDouble()] ?? [];
      for (var b in boxes) {
        if (searchQuery.isEmpty || z.nomZone.toLowerCase().contains(searchQuery.toLowerCase()) || b.toString() == searchQuery) {
          boxesList.add({"zone": z.nomZone, "box": b});
        }
      }
    }
    return boxesList;
  }

  // Méthode pour gérer les réservations
  void _onReservationChanged(Map<String, dynamic> item, bool isReserved) {
    setState(() {
      if (isReserved) {
        // Ajouter l'item à la liste des sélectionnés s'il n'y est pas déjà
        if (!selectedItems.any((selected) => 
            selected["zone"] == item["zone"] && selected["box"] == item["box"])) {
          selectedItems.add(item);
          cartItemCount++;
        }
      } else {
        // Retirer l'item de la liste des sélectionnés
        selectedItems.removeWhere((selected) => 
            selected["zone"] == item["zone"] && selected["box"] == item["box"]);
        cartItemCount--;
        if (cartItemCount < 0) cartItemCount = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final availablePrices = _getAvailablePrices();
    final boxes = _getFilteredBoxes();

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            title: 'Marchés',
            subtitle: 'Découvrez les marchés près de chez vous',
            heroTag: 'market_title',
                          rightWidget: AnimatedBadgeButton(
              icon: Icons.add_business_outlined,
              badgeCount: cartItemCount,
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartScreen(
                      reservedItems: selectedItems, 
                      selectedPrice: selectedPrice,
                      onItemRemoved: (removedItem) {
                        setState(() {
                          selectedItems.removeWhere((selected) => 
                              selected["zone"] == removedItem["zone"] && 
                              selected["box"] == removedItem["box"]);
                          cartItemCount--;
                          if (cartItemCount < 0) cartItemCount = 0;
                        });
                      },
                    ),
                  ),
                );
              },
              backgroundColor: Colors.pink,
              iconColor: Colors.white,
              animationDuration: const Duration(milliseconds: 150),
              badgeAnimationDuration: const Duration(milliseconds: 200),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          MarketSearchOverlay(
            placeholder: 'Rechercher une zone ou un numéro de box...',
            onSearchChanged: _onSearchChanged,
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: PriceSelector(
                    availablePrices: availablePrices,
                    selectedPrice: selectedPrice,
                    onPriceSelected: _onPriceSelected,
                  ),
                ),
                BoxesList(
                  boxes: boxes,
                  selectedPrice: selectedPrice,
                  selectedItems: selectedItems, 
                  onReservationChanged: _onReservationChanged, 
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}