import 'dart:convert';

import 'package:app/features/search/data_sources/product_api_data_source.dart';
import 'package:app/features/search/dtos/grocery_item_dto.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:http/http.dart' as http;

class HttpProductApiDataSource implements ProductApiDataSource {
  final http.Client client;
  final Uri productsUri;

  const HttpProductApiDataSource({
    required this.client,
    required this.productsUri,
  });

  @override
  Future<List<GroceryItem>> searchProducts({
    required String query,
    required String pinCode,
  }) async {
    final normalizedQuery = query.trim();
    final normalizedPinCode = pinCode.trim();

    if (normalizedQuery.isEmpty) {
      return [];
    }

    if (normalizedPinCode.isEmpty) {
      throw const ProductApiException(
        'PIN code is required to search products.',
      );
    }

    final requestUri = productsUri.replace(
      queryParameters: {
        ...productsUri.queryParameters,
        'query': normalizedQuery,
        'pinCode': normalizedPinCode,
      },
    );

    final response = await client.get(
      requestUri,
      headers: const {
        'Accept': 'application/json',
      },
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ProductApiException(
        'Product API request failed with status '
        '${response.statusCode}.',
      );
    }

    final dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw const ProductApiException(
        'Product API returned invalid JSON.',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ProductApiException(
        'Product API returned an invalid response.',
      );
    }

    final products = decoded['products'];

    if (products is! List) {
      throw const ProductApiException(
        'Product API response is missing the products list.',
      );
    }

    try {
      return products.map((product) {
        if (product is! Map) {
          throw const FormatException(
            'Invalid product payload.',
          );
        }

        final json = Map<String, dynamic>.from(product);

        return GroceryItemDto.fromJson(json).toModel();
      }).toList();
    } on FormatException catch (error) {
      throw ProductApiException(
        'Product API returned invalid product data: '
        '${error.message}',
      );
    } on TypeError {
      throw const ProductApiException(
        'Product API returned invalid product data.',
      );
    }
  }
}

class ProductApiException implements Exception {
  final String message;

  const ProductApiException(this.message);

  @override
  String toString() => 'ProductApiException: $message';
}