import 'package:app/features/search/data/grocery_catalog.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class MockProductRepository implements ProductRepository {
  const MockProductRepository();

  @override
  Future<List<GroceryItem>> searchProducts({
    required String query,
    required String pinCode,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();

    if (normalizedQuery.isEmpty) {
      return [];
    }

    return GroceryCatalog.items.where((item) {
      final searchableText = [
        item.category,
        item.brand,
        item.name,
        item.quantity,
      ].join(' ').toLowerCase();

      return searchableText.contains(normalizedQuery);
    }).toList();
  }
}