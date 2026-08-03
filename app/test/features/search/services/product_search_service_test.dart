import 'package:app/features/search/repositories/mock_product_repository.dart';
import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProductSearchService searchService;

  setUp(() {
    searchService = const ProductSearchService(
      productRepository: MockProductRepository(),
    );
  });

  group('ProductSearchService', () {
    test('returns empty results for an empty query', () {
      final results = searchService.search('');

      expect(results, isEmpty);
    });

    test('returns empty results for a whitespace-only query', () {
      final results = searchService.search('   ');

      expect(results, isEmpty);
    });

    test('searches by category', () {
      final results = searchService.search('milk');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.category.toLowerCase().contains('milk'),
        ),
        isTrue,
      );
    });

    test('searches by brand', () {
      final results = searchService.search('Fortune');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.brand.toLowerCase() == 'fortune',
        ),
        isTrue,
      );
    });

    test('searches by product name', () {
      final results = searchService.search('Basmati');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.name.toLowerCase().contains('basmati'),
        ),
        isTrue,
      );
    });

    test('searches by quantity', () {
      final results = searchService.search('5 kg');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.quantity.toLowerCase().contains('5 kg'),
        ),
        isTrue,
      );
    });

    test('search is case insensitive', () {
      final lowerCaseResults = searchService.search('milk');
      final upperCaseResults = searchService.search('MILK');

      expect(
        upperCaseResults.map((item) => item.id).toList(),
        lowerCaseResults.map((item) => item.id).toList(),
      );
    });

    test('trims leading and trailing whitespace', () {
      final normalResults = searchService.search('rice');
      final paddedResults = searchService.search('   rice   ');

      expect(
        paddedResults.map((item) => item.id).toList(),
        normalResults.map((item) => item.id).toList(),
      );
    });

    test('supports combined searchable text', () {
      final results =
          searchService.search('India Gate Basmati Rice 5 kg');

      expect(results, isNotEmpty);
      expect(results.first.id, 'RICE001');
    });

    test('returns no results for an unknown product', () {
      final results =
          searchService.search('product-that-does-not-exist');

      expect(results, isEmpty);
    });
  });
}