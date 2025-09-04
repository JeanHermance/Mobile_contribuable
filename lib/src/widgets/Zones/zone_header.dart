import 'package:contribuable/src/core/app_color.dart';
import 'package:flutter/material.dart';

class ZoneHeader extends StatelessWidget {
  const ZoneHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            Icons.local_offer,
            color: AppColors.getPrimary(context),
            size: 20,
          ),
          const SizedBox(width: 8),
          const Text(
            'Zones Disponibles',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}