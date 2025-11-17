import 'package:flutter/material.dart';

class CardData {
  final String text;
  final String descriptionText;
  final String? imageUrl;
  final double rating;

  CardData(
      this.text, {
        required this.descriptionText,
        this.imageUrl,
        required this.rating,
      });
}
