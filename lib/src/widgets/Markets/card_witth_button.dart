import 'package:flutter/material.dart';

class CardWithButton extends StatelessWidget {
  final List<Widget> content;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final IconData? headerIcon;
  final String? headerTitle;
  final Color? headerIconColor;
  final TextStyle? headerTextStyle;

  const CardWithButton({
    super.key,
    required this.content,
    this.margin,
    this.padding,
    this.headerIcon,
    this.headerTitle,
    this.headerIconColor,
    this.headerTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: margin ?? const EdgeInsets.all(16.0),
      padding: padding ?? const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header avec icône et titre
          if (headerIcon != null || headerTitle != null)
            Container(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (headerIcon != null) ...[
                    Icon(
                      headerIcon,
                      size: 24.0,
                      color: headerIconColor ?? Theme.of(context).primaryColor,
                    ),
                    if (headerTitle != null) const SizedBox(width: 8.0),
                  ],
                  if (headerTitle != null)
                    Text(
                      headerTitle!,
                      style: headerTextStyle ??
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                    ),
                ],
              ),
            ),

          // Contenu flexible avec Wrap
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Wrap(
              spacing: 8, // espace horizontal entre boutons
              runSpacing: 8, // espace vertical entre lignes
              children: content,
            )
          )
        ],
      ),
    );
  }
}