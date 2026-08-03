import 'package:app/features/search/data_sources/product_api_data_source.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class ApiProductRepository implements ProductRepository {
  final ProductApiDataSource dataSource;

  const ApiProductRepository({
    required this.dataSource,
  });

  @override
  Future<List<GroceryItem>> getProducts() {
    return dataSource.fetchProducts();
  }
}