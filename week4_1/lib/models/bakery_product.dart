import 'package:flutter/material.dart';

class BakeryProduct {
  const BakeryProduct({
    required this.id,
    required this.name,
    required this.flavor,
    required this.price,
    required this.calories,
    required this.time,
    required this.weight,
    required this.description,
    required this.cardImagePath,
    required this.detailImagePath,
    required this.cardColor,
  });

  final String id;
  final String name;
  final String flavor;
  final double price;
  final String calories;
  final String time;
  final String weight;
  final String description;
  final String cardImagePath;
  final String detailImagePath;
  final Color cardColor;
}
