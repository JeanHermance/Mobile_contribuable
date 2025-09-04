import 'package:flutter/material.dart';

class PlacesDisplay extends StatelessWidget {
  final List<String> places = ['A-32', 'A-34', 'A-35'];
  // const PlacesDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const    Color(0xFF58D68D).withOpacity(0.7),
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: places.asMap().entries.map((entry) {
          int index = entry.key + 1;
          String place = entry.value;
          
          return RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "$index) Place: ",
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: place,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}