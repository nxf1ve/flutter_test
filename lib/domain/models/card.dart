import 'package:flutter/material.dart';

class CardData {
  final String text;
  final IconData icon;
  final String descriptionText;
  final String? imageUrl;
  final double price;

  CardData(
      this.text, {
        required this.descriptionText,
        this.icon = Icons.icecream,
        this.imageUrl,
        required this.price,
      });
}
