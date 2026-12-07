import 'package:async/async.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_case/data/components/custom_search_bar.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';
import 'package:flutter_case/data/service/product_service.dart';

abstract class CustomSearchBarViewModel extends State<CustomSearchBar> {
  late final TextEditingController _textController;
  late final SearchController _searchController;
  late final ValueNotifier<List<ProductItemModel>> _suggestionListNotifier;

  CancelableOperation<List<ProductItemModel>?>? _cancelableOperation;

  SearchController get searchController => _searchController;
  TextEditingController get textController => _textController;

  ValueNotifier<List<ProductItemModel>> get suggestionListNotifier =>
      _suggestionListNotifier;

  @override
  void initState() {
    super.initState();

    _textController = TextEditingController();
    _searchController = SearchController();
    _suggestionListNotifier = ValueNotifier<List<ProductItemModel>>([]);
  }

  @override
  void dispose() {
    _cancelableOperation?.cancel();

    _textController.dispose();
    _searchController.dispose();
    _suggestionListNotifier.dispose();

    super.dispose();
  }

  Future<void> searchQuery(String query) async {
    if (query.length < 3) {
      _cancelableOperation?.cancel();
      _suggestionListNotifier.value = [];
      return;
    }

    _cancelableOperation?.cancel();
    _suggestionListNotifier.value = [];

    final cancelToken = CancelToken();

    final operation = CancelableOperation<List<ProductItemModel>?>.fromFuture(
      _performSearch(query, cancelToken),
      onCancel: () {
        cancelToken.cancel("Search operation cancelled");
      },
    );

    _cancelableOperation = operation;

    final products = await operation.valueOrCancellation();

    // Önceki aramanın sonucu yeni aramayı etkilemesin.
    if (identical(_cancelableOperation, operation)) {
      _suggestionListNotifier.value = products ?? [];
    }
  }

  Future<List<ProductItemModel>?> _performSearch(
    String query,
    CancelToken cancelToken,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));

    if (cancelToken.isCancelled) return null;

    final productService = ProductService();

    return productService.productSearch(query: query, cancelToken: cancelToken);
  }
}
