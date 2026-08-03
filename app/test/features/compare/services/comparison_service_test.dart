import 'package:app/features/compare/services/comparison_service.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/models/retailer_offer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ComparisonService', () {
    test('sorts eligible offers from cheapest to most expensive', () {
      final item = GroceryItem(
        id: 'TEST001',
        category: 'Test',
        brand: 'Test Brand',
        name: 'Test Product',
        quantity: '1 unit',
        imageUrl: '',
        offers: [
          RetailerOffer(
            retailerId: 'blinkit',
            mrp: 100,
            sellingPrice: 90,
            savings: 10,
            deliveryTime: '20 min',
            inStock: true,
            productUrl: '',
          ),
          RetailerOffer(
            retailerId: 'jiomart',
            mrp: 100,
            sellingPrice: 70,
            savings: 30,
            deliveryTime: '30 min',
            inStock: true,
            productUrl: '',
          ),
          RetailerOffer(
            retailerId: 'zepto',
            mrp: 100,
            sellingPrice: 80,
            savings: 20,
            deliveryTime: '22 min',
            inStock: true,
            productUrl: '',
          ),
        ],
      );

      final offers = ComparisonService.eligibleOffers(item);

      expect(offers.length, 3);
      expect(offers[0].retailerId, 'jiomart');
      expect(offers[0].sellingPrice, 70);
      expect(offers[1].retailerId, 'zepto');
      expect(offers[1].sellingPrice, 80);
      expect(offers[2].retailerId, 'blinkit');
      expect(offers[2].sellingPrice, 90);
    });

    test('removes out-of-stock offers', () {
      final item = GroceryItem(
        id: 'TEST002',
        category: 'Test',
        brand: 'Test Brand',
        name: 'Test Product',
        quantity: '1 unit',
        imageUrl: '',
        offers: [
          RetailerOffer(
            retailerId: 'jiomart',
            mrp: 100,
            sellingPrice: 50,
            savings: 50,
            deliveryTime: '30 min',
            inStock: false,
            productUrl: '',
          ),
          RetailerOffer(
            retailerId: 'blinkit',
            mrp: 100,
            sellingPrice: 80,
            savings: 20,
            deliveryTime: '20 min',
            inStock: true,
            productUrl: '',
          ),
        ],
      );

      final offers = ComparisonService.eligibleOffers(item);

      expect(offers.length, 1);
      expect(offers.first.retailerId, 'blinkit');
    });

    test('removes offers from unknown retailers', () {
      final item = GroceryItem(
        id: 'TEST003',
        category: 'Test',
        brand: 'Test Brand',
        name: 'Test Product',
        quantity: '1 unit',
        imageUrl: '',
        offers: [
          RetailerOffer(
            retailerId: 'unknown_retailer',
            mrp: 100,
            sellingPrice: 10,
            savings: 90,
            deliveryTime: '5 min',
            inStock: true,
            productUrl: '',
          ),
          RetailerOffer(
            retailerId: 'blinkit',
            mrp: 100,
            sellingPrice: 80,
            savings: 20,
            deliveryTime: '20 min',
            inStock: true,
            productUrl: '',
          ),
        ],
      );

      final offers = ComparisonService.eligibleOffers(item);

      expect(offers.length, 1);
      expect(offers.first.retailerId, 'blinkit');
    });

    test('places offers with unavailable prices last', () {
      final item = GroceryItem(
        id: 'TEST004',
        category: 'Test',
        brand: 'Test Brand',
        name: 'Test Product',
        quantity: '1 unit',
        imageUrl: '',
        offers: [
          RetailerOffer(
            retailerId: 'blinkit',
            mrp: 100,
            sellingPrice: null,
            savings: null,
            deliveryTime: '20 min',
            inStock: true,
            productUrl: '',
          ),
          RetailerOffer(
            retailerId: 'zepto',
            mrp: 100,
            sellingPrice: 80,
            savings: 20,
            deliveryTime: '22 min',
            inStock: true,
            productUrl: '',
          ),
        ],
      );

      final offers = ComparisonService.eligibleOffers(item);

      expect(offers.length, 2);
      expect(offers.first.retailerId, 'zepto');
      expect(offers.last.retailerId, 'blinkit');
      expect(offers.last.sellingPrice, isNull);
    });

    test('returns the lowest available selling price', () {
      final offers = [
        RetailerOffer(
          retailerId: 'jiomart',
          mrp: 100,
          sellingPrice: 70,
          savings: 30,
          deliveryTime: '30 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 100,
          sellingPrice: 90,
          savings: 10,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
      ];

      final lowestPrice = ComparisonService.lowestPrice(offers);

      expect(lowestPrice, 70);
    });

    test('returns null when no selling price is available', () {
      final offers = [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 100,
          sellingPrice: null,
          savings: null,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
      ];

      final lowestPrice = ComparisonService.lowestPrice(offers);

      expect(lowestPrice, isNull);
    });

    test('identifies all retailers tied for best price', () {
      final blinkit = RetailerOffer(
        retailerId: 'blinkit',
        mrp: 100,
        sellingPrice: 80,
        savings: 20,
        deliveryTime: '20 min',
        inStock: true,
        productUrl: '',
      );

      final amazonFresh = RetailerOffer(
        retailerId: 'amazon_fresh',
        mrp: 100,
        sellingPrice: 80,
        savings: 20,
        deliveryTime: 'Today',
        inStock: true,
        productUrl: '',
      );

      final zepto = RetailerOffer(
        retailerId: 'zepto',
        mrp: 100,
        sellingPrice: 90,
        savings: 10,
        deliveryTime: '22 min',
        inStock: true,
        productUrl: '',
      );

      const lowestPrice = 80.0;

      expect(
        ComparisonService.isBestPrice(blinkit, lowestPrice),
        isTrue,
      );

      expect(
        ComparisonService.isBestPrice(amazonFresh, lowestPrice),
        isTrue,
      );

      expect(
        ComparisonService.isBestPrice(zepto, lowestPrice),
        isFalse,
      );
    });
  });
}