import 'package:flutter/material.dart';

class MinimalModel {
  final String title;
  final Color accentColor;
  final String ctaLabel;

  MinimalModel({
    this.title = 'Dziecięcy Lublin',
    required this.accentColor,
    this.ctaLabel = '+ Dodaj rzecz',
  });
}