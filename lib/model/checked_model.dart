import 'package:flutter/material.dart';

class CardDataModel {
  final ValueNotifier<bool> isChecked;
  final TextEditingController quantityController;

  CardDataModel({
    required this.isChecked,
    required this.quantityController,
  });
}
