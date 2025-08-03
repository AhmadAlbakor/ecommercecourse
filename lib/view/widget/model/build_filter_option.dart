import 'package:flutter/material.dart';

Widget buildFilterOption(
  String label,
  String value,
  String selectedValue,
  void Function(String) onSelected,
) {
  final isSelected = selectedValue == value;
  return ChoiceChip(
    label: Text(label),
    selected: isSelected,
    onSelected: (_) => onSelected(value),
    selectedColor: Colors.blue,
    labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
  );
}
