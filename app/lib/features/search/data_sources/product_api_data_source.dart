import 'package:app/features/search/models/grocery_item.dart';

abstract class ProductApiDataSource {
  Future<List<GroceryItem>> fetchProducts();
}