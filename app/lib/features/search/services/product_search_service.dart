import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class ProductSearchService {
  final ProductRepository productRepository;

  const ProductSearchService({
    required this.productRepository,
  });

  Future<List<GroceryItem>> search({
    required String query,
    required String pinCode,
  }) async {
    final normalizedQuery = query.trim();
    final normalizedPinCode = pinCode.trim();

    if (normalizedQuery.isEmpty) {
      return [];
    }

    if (normalizedPinCode.isEmpty) {
      return [];
    }

    return productRepository.searchProducts(
      query: normalizedQuery,
      pinCode: normalizedPinCode,
    );
  }
}