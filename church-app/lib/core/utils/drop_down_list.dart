import 'package:flutter/material.dart';

class DropdownItemBuilder<T> {
  final List<DropdownMenuItem<T>> items;

  /// 🔹 Liste simple
  /// Exemple : ["Chant", "Technique"]
  DropdownItemBuilder.fromList(List<T> values)
    : items = values.map(
      (value) => DropdownMenuItem<T>(
        value: value,
        child: Text(value.toString()),
      ),
    ).toList();

  /// 🔹 Liste de Map
  /// Utilise :
  DropdownItemBuilder.fromMapList(List<Map<String, dynamic>> values)
    : items = values.map(
      (map) => DropdownMenuItem<T>(
        value: map['value'] as T,
        child: Text(map['label'].toString()),
      ),
    ).toList();
}
