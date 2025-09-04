import 'package:contribuable/src/widgets/Home/market_banner.dart';
import 'package:contribuable/src/widgets/Home/news_header.dart';
import 'package:contribuable/src/widgets/Home/subscription_section.dart';
import 'package:contribuable/src/widgets/Home/welcome_header.dart';
import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0D4F2C), // Vert foncé
            Color(0xFF2ECC71), // Vert moderne
            Color(0xFF58D68D), // Vert clair
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WelcomeHeader(userName: 'User'),
          SizedBox(height: 16.0),
          MarketBanner(),
          SizedBox(height: 16.0),
          NewsHeader(),
          SizedBox(height: 12.0),
          SubscriptionSection(),
          SizedBox(height: 40.0),
        ],
      ),
    );
  }
}