import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/models/retailer_offer.dart';

class GroceryItemDto {
  final String id;
  final String category;
  final String brand;
  final String name;
  final String quantity;
  final String imageUrl;
  final List<RetailerOffer> offers;

  const GroceryItemDto({
    required this.id,
    required this.category,
    required this.brand,
    required this.name,
    required this.quantity,
    required this.imageUrl,
    required this.offers,
  });

  factory GroceryItemDto.fromJson(Map<String, dynamic> json) {
    final rawOffers = json['offers'];

    return GroceryItemDto(
      id: _requiredString(json, 'id'),
      category: _requiredString(json, 'category'),
      brand: _requiredString(json, 'brand'),
      name: _requiredString(json, 'name'),
      quantity: _requiredString(json, 'quantity'),
      imageUrl: _optionalString(json['imageUrl']),
      offers: rawOffers is List
          ? rawOffers
              .map(
                (offer) => _offerFromJson(
                  Map<String, dynamic>.from(offer as Map),
                ),
              )
              .toList()
          : <RetailerOffer>[],
    );
  }

  GroceryItem toModel() {
    return GroceryItem(
      id: id,
      category: category,
      brand: brand,
      name: name,
      quantity: quantity,
      imageUrl: imageUrl,
      offers: offers,
    );
  }

  static RetailerOffer _offerFromJson(
    Map<String, dynamic> json,
  ) {
    return RetailerOffer(
      retailerId: _requiredString(json, 'retailerId'),
      mrp: _optionalDouble(json['mrp']),
      sellingPrice: _optionalDouble(json['sellingPrice']),
      savings: _optionalDouble(json['savings']),
      deliveryTime: _nullableString(json['deliveryTime']),
      inStock: json['inStock'] == true,
      productUrl: _optionalString(json['productUrl']),
    );
  }

  static String _requiredString(
    Map<String, dynamic> json,
    String key,
  ) {
    final value = json[key];

    if (value is! String || value.trim().isEmpty) {
      throw FormatException(
        'Missing or invalid required field: $key',
      );
    }

    return value.trim();
  }

  static String _optionalString(dynamic value) {
    if (value is String) {
      return value.trim();
    }

    return '';
  }

  static String? _nullableString(dynamic value) {
    if (value is! String) {
      return null;
    }

    final trimmed = value.trim();

    return trimmed.isEmpty ? null : trimmed;
  }

  static double? _optionalDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }

    return null;
  }
}