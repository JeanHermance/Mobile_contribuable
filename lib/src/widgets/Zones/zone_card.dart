import 'package:flutter/material.dart';

class ZoneCard extends StatelessWidget {
  final String sector;
  final int occupied;
  final int total;
  final String price;
  final Color accentColor;

  const ZoneCard({
    Key? key,
    required this.sector,
    required this.occupied,
    required this.total,
    required this.price,
    required this.accentColor,
  }) : super(key: key);

  double get occupancyPercentage => (occupied / total) * 100;
  
  Color get percentageColor {
    if (occupancyPercentage >= 50) return Colors.green;
    if (occupancyPercentage >= 30) return Colors.purple;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Barre colorée à gauche
          Container(
            width: 4,
            height: 60,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Contenu principal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Prix en haut
                Text(
                  sector,
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                // Ratio occupied/total
                Row(
                  children: [
                    Text(
                      '$price\t',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                
                const SizedBox(height: 4),
                
                // Total des ventes potentielles
                Text(
                  'Place Occupé: ${total - occupied} / $total',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Pourcentage à droite
          Text(
            'Disponibles:\t',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          Text(
            '${occupancyPercentage.toInt()}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: percentageColor,
            ),
          ),
        ],
      ),
    );
  }
}