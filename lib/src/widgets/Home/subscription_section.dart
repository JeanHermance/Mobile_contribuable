import 'package:contribuable/src/core/app_color.dart';
import 'package:contribuable/src/widgets/custom_button.dart';
import 'package:contribuable/src/widgets/Home/places_display.dart';
import 'package:flutter/material.dart';

class SubscriptionSection extends StatelessWidget {
  const SubscriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 1,
          child: SubscriptionPricing(),
        ),
        const SizedBox(width: 16.0),
        Expanded(
          flex: 1,
          child: PlacesDisplay(),
        ),
      ],
    );
  }
}

class SubscriptionPricing extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tarif d'abonnement:",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const Text(
          "500 Ar",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 8),
        CustomButton(
          text: "2000 Ar",
          onPressed: () {},
          textColor: AppColors.lightPrimary,
          backgroundColor: Colors.white,
          borderRadius: 6.0,
          paddingVertical: 12.0,
          paddingHorizontal: 12.0,
          icon: Icons.arrow_outward_rounded,
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
      ],
    );
  }
}