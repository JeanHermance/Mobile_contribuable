import 'package:contribuable/src/core/app_color.dart';
import 'package:contribuable/src/widgets/common/animated_cart_button.dart';
import 'package:contribuable/src/widgets/common/styled_title.dart'; // Import du nouveau composant
import 'package:flutter/material.dart';

class WelcomeHeader extends StatelessWidget {
  final String userName;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final int? notificationCount;

  const WelcomeHeader({
    super.key,
    required this.userName,
    this.onProfileTap,
    this.onNotificationTap,
    this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        children: [
          // Section de bienvenue
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Texte de bienvenue avec le composant StyledTitle
                Row(
                  children: [
                    StyledTitle(
                      title: 'Bienvenue, ',
                      color: AppColors.getButtonText(context),
                      fontSize: 32.0,
                      fontWeight: FontWeight.bold,
                    ),
                    StyledTitle(
                      title: userName,
                      color: Colors.deepOrange,
                      fontSize: 32.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
          
          // Actions à droite (notifications) utilisant le composant réutilisable
          AnimatedBadgeButton(
            icon: Icons.notifications_outlined,
            badgeCount: notificationCount ?? 0,
            onPressed: onNotificationTap,
            backgroundColor: Colors.pink,
            iconColor: Colors.white,
            animationDuration: const Duration(milliseconds: 150),
            badgeAnimationDuration: const Duration(milliseconds: 200),
            borderRadius: BorderRadius.circular(20),
          ),
        ],
      ),
    );
  }
}