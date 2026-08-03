import 'package:app/features/search/models/grocery_item.dart';

abstract class ProductRepository {
  Future<List<GroceryItem>> searchProducts({
    required String query,
    required String pinCode,
  });
}