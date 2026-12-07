import 'package:flutter/material.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';
import 'package:flutter_case/data/screens/products_screen.dart';
import 'package:flutter_case/data/service/product_service.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

abstract class ProductScreenViewModel extends State<ProductsScreen> {
  late final PagingController<int, ProductItemModel> _pagingController;
  int? _nextCursor;

  PagingController<int, ProductItemModel> get pagingController =>
      _pagingController;

  @override
  void initState() {
    _pagingController = PagingController<int, ProductItemModel>(
      getNextPageKey: (state) {
        if (state.keys == null) {
          return 0;
        }
        return _nextCursor;
      },
      fetchPage: (pageKey) async {
        final ProductService productService = ProductService();
        final products = await productService.productList(
          lastProductID: pageKey,
        );
        _nextCursor = products.last.id;
        return products;
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  void refresh() {
    _pagingController.refresh();
  }
}
