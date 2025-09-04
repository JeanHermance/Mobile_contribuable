import 'package:flutter/material.dart';
import 'package:contribuable/src/widgets/common/styled_title.dart'; // Import du composant StyledTitle

class GradientHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? rightWidget;
  final List<Color>? gradientColors;
  final EdgeInsets? padding;
  final String? heroTag;

  const GradientHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.rightWidget,
    this.gradientColors,
    this.padding,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final defaultColors = [
      const Color(0xFF0D4F2C), // Vert foncé
      const Color(0xFF2ECC71), // Vert moderne
      const Color(0xFF58D68D), // Vert clair
    ];

    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.fromLTRB(20, 20, 20, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors ?? defaultColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0.0, 0.6, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: (gradientColors?.first ?? defaultColors.first).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Colonne avec les textes
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre du header avec animation utilisant StyledTitle
                  heroTag != null
                      ? Hero(
                          tag: heroTag!,
                          child: Material(
                            color: Colors.transparent,
                            child: StyledTitle(
                              title: title,
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 32,
                              letterSpacing: -0.5,
                            ),
                          ),
                        )
                      : StyledTitle(
                          title: title,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 32,
                          letterSpacing: -0.5,
                        ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                        ),
                  ),
                  const SizedBox(height: 4),
                  // Petite ligne décorative
                  Container(
                    width: 60,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
            // Widget à droite (optionnel)
            if (rightWidget != null) rightWidget!,
          ],
        ),
      ),
    );
  }
}