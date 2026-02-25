import 'package:flutter/material.dart';
import 'package:untitled24/product_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> favoriteIds = {}; // product.id lar



  bool isFavorite(String productId) => favoriteIds.contains(productId);

  void toggle(String productId) {
    if (isFavorite(productId)) {
      favoriteIds.remove(productId);
    } else {
      favoriteIds.add(productId);
    }
    notifyListeners();
  }

  List<String> get ids => favoriteIds.toList(growable: false);

}