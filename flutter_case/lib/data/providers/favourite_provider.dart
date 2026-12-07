import 'package:flutter/material.dart';
import 'package:flutter_case/data/core/utils/cache.dart';
import 'package:flutter_case/data/core/utils/logger_mixin.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';

class FavouriteProvider extends ChangeNotifier with LoggerMixin {
  static const String _favouriteBoxName = "favourites";

  late final SimpleCache<ProductItemModel> _cache;

  List<ProductItemModel> _favouriteProducts = [];

  List<ProductItemModel> get favouriteProducts => _favouriteProducts;

  @override
  void dispose() {
    _cache.dispose();
    super.dispose();
  }

  Future<void> cacheLoad() async {
    _cache = SimpleCache<ProductItemModel>(_favouriteBoxName);
    await _cache.initCache();
    _favouriteProducts = _cache.getAll();
  }

  Future<void> saveFavourite(ProductItemModel item) async {
    if (item.id != null) {
      await _cache.save(key: "${item.id}", value: item);
      _favouriteProducts.add(item);
      notifyListeners();
    }
  }

  Future<void> removeFavourite(ProductItemModel item) async {
    await _cache.delete(key: "${item.id}");
    _favouriteProducts.remove(item);
    notifyListeners();
  }

  bool isFavourite(ProductItemModel item) {
    if (item.id == null) {
      return false;
    } else {
      return _cache.keys.contains("${item.id}");
    }
  }
}
