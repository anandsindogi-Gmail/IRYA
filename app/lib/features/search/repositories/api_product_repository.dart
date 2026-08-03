import 'package:app/features/search/data_sources/product_api_data_source.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class ApiProductRepository implements ProductRepository {
  final ProductApiDataSource dataSource;

  const ApiProductRepository({
    required this.dataSource,
  });

  @override
  Future<List<GroceryItem>> searchProducts({
    required String query,
    required String pinCode,
  }) {
    return dataSource.searchProducts(
      query: query,
      pinCode: pinCode,
    );
  }
}