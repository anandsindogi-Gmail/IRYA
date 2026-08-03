import 'package:app/features/search/dtos/grocery_item_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GroceryItemDto', () {
    test('parses a complete product payload', () {
      final json = <String, dynamic>{
        'id': 'MILK001',
        'category': 'Milk',
        'brand': 'Nandini',
        'name': 'Toned Milk',
        'quantity': '500 ml',
        'imageUrl': 'https://example.com/milk.jpg',
        'offers': [
          {
            'retailerId': 'blinkit',
            'mrp': 30,
            'sellingPrice': 26,
            'savings': 4,
            'deliveryTime': '20 min',
            'inStock': true,
            'productUrl': 'https://example.com/deal',
          },
        ],
      };

      final dto = GroceryItemDto.fromJson(json);
      final model = dto.toModel();

      expect(model.id, 'MILK001');
      expect(model.category, 'Milk');
      expect(model.brand, 'Nandini');
      expect(model.name, 'Toned Milk');
      expect(model.quantity, '500 ml');
      expect(model.imageUrl, 'https://example.com/milk.jpg');

      expect(model.offers.length, 1);

      final offer = model.offers.first;

      expect(offer.retailerId, 'blinkit');
      expect(offer.mrp, 30.0);
      expect(offer.sellingPrice, 26.0);
      expect(offer.savings, 4.0);
      expect(offer.deliveryTime, '20 min');
      expect(offer.inStock, isTrue);
      expect(offer.productUrl, 'https://example.com/deal');
    });

    test('converts integer and decimal prices to doubles', () {
      final json = <String, dynamic>{
        'id': 'TEST001',
        'category': 'Test',
        'brand': 'Test Brand',
        'name': 'Test Product',
        'quantity': '1 unit',
        'offers': [
          {
            'retailerId': 'zepto',
            'mrp': 100,
            'sellingPrice': 89.5,
            'savings': 10.5,
            'inStock': true,
            'productUrl': '',
          },
        ],
      };

      final model = GroceryItemDto.fromJson(json).toModel();
      final offer = model.offers.first;

      expect(offer.mrp, 100.0);
      expect(offer.sellingPrice, 89.5);
      expect(offer.savings, 10.5);
    });

    test('uses safe defaults for optional product fields', () {
      final json = <String, dynamic>{
        'id': 'TEST002',
        'category': 'Test',
        'brand': 'Test Brand',
        'name': 'Test Product',
        'quantity': '1 unit',
      };

      final model = GroceryItemDto.fromJson(json).toModel();

      expect(model.imageUrl, '');
      expect(model.offers, isEmpty);
    });

    test('uses safe defaults for optional offer fields', () {
      final json = <String, dynamic>{
        'id': 'TEST003',
        'category': 'Test',
        'brand': 'Test Brand',
        'name': 'Test Product',
        'quantity': '1 unit',
        'offers': [
          {
            'retailerId': 'jiomart',
          },
        ],
      };

      final model = GroceryItemDto.fromJson(json).toModel();
      final offer = model.offers.first;

      expect(offer.retailerId, 'jiomart');
      expect(offer.mrp, isNull);
      expect(offer.sellingPrice, isNull);
      expect(offer.savings, isNull);
      expect(offer.deliveryTime, isNull);
      expect(offer.inStock, isFalse);
      expect(offer.productUrl, '');
    });

    test('trims string values', () {
      final json = <String, dynamic>{
        'id': '  TEST004  ',
        'category': '  Rice  ',
        'brand': '  India Gate  ',
        'name': '  Basmati Rice  ',
        'quantity': '  5 kg  ',
        'imageUrl': '  https://example.com/rice.jpg  ',
        'offers': [
          {
            'retailerId': '  blinkit  ',
            'deliveryTime': '  20 min  ',
            'inStock': true,
            'productUrl': '  https://example.com/deal  ',
          },
        ],
      };

      final model = GroceryItemDto.fromJson(json).toModel();
      final offer = model.offers.first;

      expect(model.id, 'TEST004');
      expect(model.category, 'Rice');
      expect(model.brand, 'India Gate');
      expect(model.name, 'Basmati Rice');
      expect(model.quantity, '5 kg');
      expect(model.imageUrl, 'https://example.com/rice.jpg');

      expect(offer.retailerId, 'blinkit');
      expect(offer.deliveryTime, '20 min');
      expect(offer.productUrl, 'https://example.com/deal');
    });

    test('converts blank delivery time to null', () {
      final json = <String, dynamic>{
        'id': 'TEST005',
        'category': 'Test',
        'brand': 'Test Brand',
        'name': 'Test Product',
        'quantity': '1 unit',
        'offers': [
          {
            'retailerId': 'blinkit',
            'deliveryTime': '   ',
            'inStock': true,
          },
        ],
      };

      final model = GroceryItemDto.fromJson(json).toModel();

      expect(model.offers.first.deliveryTime, isNull);
    });

    test('ignores non-numeric optional prices', () {
      final json = <String, dynamic>{
        'id': 'TEST006',
        'category': 'Test',
        'brand': 'Test Brand',
        'name': 'Test Product',
        'quantity': '1 unit',
        'offers': [
          {
            'retailerId': 'blinkit',
            'mrp': '100',
            'sellingPrice': '90',
            'savings': '10',
            'inStock': true,
          },
        ],
      };

      final model = GroceryItemDto.fromJson(json).toModel();
      final offer = model.offers.first;

      expect(offer.mrp, isNull);
      expect(offer.sellingPrice, isNull);
      expect(offer.savings, isNull);
    });

    test('throws FormatException when product id is missing', () {
      final json = <String, dynamic>{
        'category': 'Milk',
        'brand': 'Nandini',
        'name': 'Toned Milk',
        'quantity': '500 ml',
      };

      expect(
        () => GroceryItemDto.fromJson(json),
        throwsA(isA<FormatException>()),
      );
    });

    test('throws FormatException when required product field is blank', () {
      final json = <String, dynamic>{
        'id': 'TEST007',
        'category': 'Milk',
        'brand': '   ',
        'name': 'Toned Milk',
        'quantity': '500 ml',
      };

      expect(
        () => GroceryItemDto.fromJson(json),
        throwsA(isA<FormatException>()),
      );
    });

    test('throws FormatException when retailer id is missing', () {
      final json = <String, dynamic>{
        'id': 'TEST008',
        'category': 'Milk',
        'brand': 'Nandini',
        'name': 'Toned Milk',
        'quantity': '500 ml',
        'offers': [
          {
            'sellingPrice': 26,
            'inStock': true,
          },
        ],
      };

      expect(
        () => GroceryItemDto.fromJson(json),
        throwsA(isA<FormatException>()),
      );
    });
  });
}