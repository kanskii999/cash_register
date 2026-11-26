import 'package:flutter/material.dart';

void main() {
  String name1 = "Coffee Break";
  String name2 = "Нурбек";
  int quantity = 2;
  double price = 1200.5;
  bool loyalty = true;
  List<String> add = ["карамель", "миндальное молоко"];
  print("=== ЧЕК: $name1 ===");
  print("Бариста: $name2");
  print("Количество чашек: $quantity");
  print("Цена за чашку: $price тг");
  print("Добавки: $add");
  print("Карта лояльности: $loyalty");
  print("=========================");
}
