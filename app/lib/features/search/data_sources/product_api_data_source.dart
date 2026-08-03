import 'package:app/features/search/models/grocery_item.dart';

abstract class ProductApiDataSource {
  Future<List<GroceryItem>> searchProducts({
    required String query,
    required String pinCode,
  });
}