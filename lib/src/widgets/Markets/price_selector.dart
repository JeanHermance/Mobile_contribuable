import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:contribuable/src/widgets/Markets/card_witth_button.dart';

class PriceSelector extends StatelessWidget {
  final List<double> availablePrices;
  final int? selectedPrice;
  final Function(int) onPriceSelected;

  const PriceSelector({
    super.key,
    required this.availablePrices,
    required this.selectedPrice,
    required this.onPriceSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (availablePrices.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: CardWithButton(
        headerIcon: FontAwesomeIcons.moneyBillWave,
        headerTitle: "Sélectionner un montant",
        headerIconColor: Colors.green,
        content: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: availablePrices.map((prix) {
              return TextButton(
                onPressed: () {
                  onPriceSelected(prix.toInt());
                  print('Prix $prix Ar sélectionné');
                },
                style: TextButton.styleFrom(
                  backgroundColor: selectedPrice == prix.toInt()
                      ? Colors.deepOrange
                      : Colors.white,
                  foregroundColor: selectedPrice == prix.toInt()
                      ? Colors.white
                      : const Color(0xFF0D4F2C),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  side: BorderSide(
                    color: selectedPrice == prix.toInt()
                        ? Colors.deepOrange
                        : Colors.grey.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  '${prix.toInt()} Ar',
                  style: TextStyle(
                    fontWeight: selectedPrice == prix.toInt()
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}