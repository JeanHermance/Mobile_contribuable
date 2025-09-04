import 'package:flutter/material.dart';

class AppColors {
  // Couleurs pour le mode clair
  static const Color lightPrimary = Color(0xFF0D4F2C); // Vert principal
  static const Color lightBackground = Color.fromARGB(255, 211, 211, 211); // Fond blanc
  static const Color lightText = Color(0xFF1A1A1A); // Texte sombre
  static const Color lightTextSecondary = Color(0xFF757575); // Texte secondaire
  static const Color lightIcon = Color.fromARGB(255, 26, 26, 26); // Icônes sombres
  static const Color lightIconUnselected = Color.fromARGB(255, 156, 226, 158); // Icônes non sélectionnées
  static const Color lightButton = Color(0xFF2ECC71); // Bouton vert
  static const Color lightButtonText = Color(0xFFFFFFFF); // Texte du bouton

  // Couleurs pour le mode sombre
  static const Color darkPrimary = Color(0xFF2ECC71); // Vert sombre
  static const Color darkBackground = Color(0xFF121212); // Fond sombre
  static const Color darkText = Color(0xFFE0E0E0); // Texte clair
  static const Color darkTextSecondary = Color(0xFFB0B0B0); // Texte secondaire
  static const Color darkIcon = Color(0xFFE0E0E0); // Icônes claires
  static const Color darkIconUnselected = Color.fromARGB(255, 156, 226, 158); // Icônes non sélectionnées
  static const Color darkButton = Color(0xFF0D4F2C); // Bouton vert sombre
  static const Color darkButtonText = Color(0xFFE0E0E0); // Texte du bouton

  // Fonction pour obtenir les couleurs en fonction du thème
  static Color getPrimary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightPrimary : darkPrimary;

  static Color getBackground(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightBackground : darkBackground;

  static Color getText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightText : darkText;

  static Color getTextSecondary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightTextSecondary : darkTextSecondary;

  static Color getIcon(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightIcon : darkIcon;

  static Color getIconUnselected(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightIconUnselected : darkIconUnselected;

  static Color getButton(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightButton : darkButton;

  static Color getButtonText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? lightButtonText : darkButtonText;
}