import 'package:dio/dio.dart';
import 'package:flutter_case/data/core/utils/logger_mixin.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';

class ProductService with LoggerMixin {
  ProductService() {
    _dio = Dio(BaseOptions(baseUrl: _baseUrl));
  }
  static const String _baseUrl = "https://dummyjson.com/";
  late final Dio _dio;

  Future<List<ProductItemModel>> productList({
    int limit = 20,
    required int lastProductID,
  }) async {
    try {
      final Response response = await _dio.get(
        "/products",
        queryParameters: {"limit": "$limit", "skip": "$lastProductID"},
      );
      final data = response.data;
      final productData = Map.from(data).cast<String, dynamic>();
      final products = List.from(
        productData["products"] as List,
      ).cast<Map<String, dynamic>>();
      log("productList: $data");
      return products.map(ProductItemModel.fromJson).toList();
    } on DioException catch (e, stackTrace) {
      log("productList ERROR: $e");
      log("productList stackTrace: $stackTrace");
    }
    return [];
  }

  Future<void> productDetail({required int productID}) async {
    try {
      final Response response = await _dio.get("/products/$productID");
      final data = response.data;
      log("productDetail: $data");
    } on DioException catch (e, stackTrace) {
      log("productDetail ERROR: $e");
      log("productDetail stackTrace: $stackTrace");
    }
  }

  Future<void> productSearch({required String query}) async {
    try {
      final Response response = await _dio.get(
        "/products/search",
        queryParameters: {"q": query},
      );
      final data = response.data;
      log("productSearch: $data");
    } on DioException catch (e, stackTrace) {
      log("productSearch ERROR: $e");
      log("productSearch stackTrace: $stackTrace");
    }
  }
}
