import 'retailer_offer.dart';

class GroceryItem {
  final String id;
  final String category;
  final String brand;
  final String name;
  final String quantity;
  final String imageUrl;
  final List<RetailerOffer> offers;

  const GroceryItem({
    required this.id,
    required this.category,
    required this.brand,
    required this.name,
    required this.quantity,
    required this.imageUrl,
    required this.offers,
  });

  String get displayName => '$brand $name $quantity';
}