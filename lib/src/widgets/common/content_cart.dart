import 'package:contribuable/src/core/app_color.dart';
import 'package:flutter/material.dart';

class ContentCart extends StatelessWidget {
  final Widget title;
  final List<Widget> content;
  final EdgeInsets? margin;
  final EdgeInsets? padding;

  const ContentCart({
    super.key,
    required this.title,
    required this.content,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre
          DefaultTextStyle(
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.getPrimary(context),
            ),
            child: title,
          ),
          const SizedBox(height: 16),
          
          // Contenu
          ...content.map((widget) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: widget,
          )).toList(),
        ],
      ),
    );
  }
}