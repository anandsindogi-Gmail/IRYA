import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class ProductSearchService {
  final ProductRepository productRepository;

  const ProductSearchService({
    required this.productRepository,
  });

  Future<List<GroceryItem>> search(String value) async {
    final query = value.trim().toLowerCase();

    if (query.isEmpty) {
      return [];
    }

    final products = await productRepository.getProducts();

    return products.where((item) {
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