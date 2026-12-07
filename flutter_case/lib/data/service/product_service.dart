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

  Future<ProductItemModel?> productDetail({required int productID}) async {
    try {
      final Response response = await _dio.get("/products/$productID");
      final rawData = response.data;
      final data = Map.from(rawData as Map).cast<String, dynamic>();
      log("productDetail: $data");
      return ProductItemModel.fromJson(data);
    } on DioException catch (e, stackTrace) {
      log("productDetail ERROR: $e");
      log("productDetail stackTrace: $stackTrace");
    }
    return null;
  }

  Future<List<ProductItemModel>?> productSearch({
    required String query,
    CancelToken? cancelToken,
  }) async {
    try {
      final Response response = await _dio.get(
        "/products/search",
        queryParameters: {"q": query},
        cancelToken: cancelToken,
      );

      final data = response.data;
      final productData = Map.from(data).cast<String, dynamic>();

      final products = List.from(
        productData["products"] as List,
      ).cast<Map<String, dynamic>>();

      return products.map(ProductItemModel.fromJson).toList();
    } on DioException catch (e, stackTrace) {
      if (e.type == DioExceptionType.cancel) return null;

      log("productSearch ERROR: $e");
      log("productSearch stackTrace: $stackTrace");
    }

    return null;
  }
}
