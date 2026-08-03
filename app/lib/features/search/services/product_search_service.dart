import 'package:app/features/search/data/grocery_catalog.dart';
import 'package:app/features/search/models/grocery_item.dart';

class ProductSearchService {
  const ProductSearchService._();

  static List<GroceryItem> search(String value) {
    final query = value.trim().toLowerCase();

    if (query.isEmpty) {
      return [];
    }

    return GroceryCatalog.items.where((item) {
      final searchableText = [
        item.category,
        item.brand,
        item.name,
        item.quantity,
      ].join(' ').toLowerCase();

      return searchableText.contains(query);
    }).toList();
  }
}