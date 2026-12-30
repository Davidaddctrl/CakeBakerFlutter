import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:flutter/foundation.dart';

class IngredientShopViewmodel {
  final CakeBakerLogicController _controller;

  IngredientShopViewmodel(this._controller);

  ValueListenable<List<Item>> get items => _controller.itemRepository.items;
  ValueListenable<List<Ingredient>> get ingredients => _controller.itemRepository.ingredients;
  ValueListenable<Money> get money => _controller.itemRepository.money;

  void buyIngredient(String itemId) {
    _controller.buyIngredient(itemId);
  }
}