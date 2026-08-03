import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductSearchService', () {
    test('returns empty results for an empty query', () {
      final results = ProductSearchService.search('');

      expect(results, isEmpty);
    });

    test('returns empty results for a whitespace-only query', () {
      final results = ProductSearchService.search('   ');

      expect(results, isEmpty);
    });

    test('searches by category', () {
      final results = ProductSearchService.search('milk');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.category.toLowerCase().contains('milk'),
        ),
        isTrue,
      );
    });

    test('searches by brand', () {
      final results = ProductSearchService.search('Fortune');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.brand.toLowerCase() == 'fortune',
        ),
        isTrue,
      );
    });

    test('searches by product name', () {
      final results = ProductSearchService.search('Basmati');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.name.toLowerCase().contains('basmati'),
        ),
        isTrue,
      );
    });

    test('searches by quantity', () {
      final results = ProductSearchService.search('5 kg');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.quantity.toLowerCase().contains('5 kg'),
        ),
        isTrue,
      );
    });

    test('search is case insensitive', () {
      final lowerCaseResults = ProductSearchService.search('milk');
      final upperCaseResults = ProductSearchService.search('MILK');

      expect(upperCaseResults.length, lowerCaseResults.length);

      expect(
        upperCaseResults.map((item) => item.id).toList(),
        lowerCaseResults.map((item) => item.id).toList(),
      );
    });

    test('trims leading and trailing whitespace', () {
      final normalResults = ProductSearchService.search('rice');
      final paddedResults = ProductSearchService.search('   rice   ');

      expect(
        paddedResults.map((item) => item.id).toList(),
        normalResults.map((item) => item.id).toList(),
      );
    });

    test('supports combined searchable text', () {
      final results =
          ProductSearchService.search('India Gate Basmati Rice 5 kg');

      expect(results, isNotEmpty);
      expect(results.first.id, 'RICE001');
    });

    test('returns no results for an unknown product', () {
      final results =
          ProductSearchService.search('product-that-does-not-exist');

      expect(results, isEmpty);
    });
  });
}