import 'package:flutter/material.dart';
import 'custom_box_item.dart';

class BoxesList extends StatelessWidget {
  final List<Map<String, dynamic>> boxes;
  final int? selectedPrice;
  final List<Map<String, dynamic>> selectedItems; //  Liste des items sélectionnés
  final Function(Map<String, dynamic>, bool)? onReservationChanged; // Nouvelle signature

  const BoxesList({
    super.key,
    required this.boxes,
    required this.selectedPrice,
    required this.selectedItems, 
    this.onReservationChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (boxes.isEmpty && selectedPrice != null) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Aucune place disponible'),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final item = boxes[index];
          
          //  Vérifier si cet item est déjà sélectionné
          final isSelected = selectedItems.any((selected) => 
              selected["zone"] == item["zone"] && selected["box"] == item["box"]);
          
          return CustomBoxItem(
            item: item,
            selectedPrice: selectedPrice,
            isInitiallySelected: isSelected, 
            onReservationChanged: (isReserved) {
              // Passer l'item ET l'état de réservation
              onReservationChanged?.call(item, isReserved);
            },
          );
        },
        childCount: boxes.length,
      ),
    );
  }
}