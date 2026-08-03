import 'package:app/features/search/data/grocery_catalog.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/repositories/product_repository.dart';

class MockProductRepository implements ProductRepository {
  const MockProductRepository();

  @override
  List<GroceryItem> getProducts() {
    return GroceryCatalog.items;
  }
}