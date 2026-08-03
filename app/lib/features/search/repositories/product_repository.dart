import 'package:app/features/search/models/grocery_item.dart';

abstract class ProductRepository {
  List<GroceryItem> getProducts();
}