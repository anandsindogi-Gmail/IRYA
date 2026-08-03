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
    test('returns empty results for an empty query', () async {
      final results = await searchService.search('');

      expect(results, isEmpty);
    });

    test('returns empty results for a whitespace-only query', () async {
      final results = await searchService.search('   ');

      expect(results, isEmpty);
    });

    test('searches by category', () async {
      final results = await searchService.search('milk');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.category.toLowerCase().contains('milk'),
        ),
        isTrue,
      );
    });

    test('searches by brand', () async {
      final results = await searchService.search('Fortune');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.brand.toLowerCase() == 'fortune',
        ),
        isTrue,
      );
    });

    test('searches by product name', () async {
      final results = await searchService.search('Basmati');

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.name.toLowerCase().contains('basmati'),
        ),
        isTrue,
      );
    });

    test('searches by quantity', () async {
      final results = await searchService.search('5 kg');

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.quantity.toLowerCase().contains('5 kg'),
        ),
        isTrue,
      );
    });

    test('search is case insensitive', () async {
      final lowerCaseResults = await searchService.search('milk');
      final upperCaseResults = await searchService.search('MILK');

      expect(
        upperCaseResults.map((item) => item.id).toList(),
        lowerCaseResults.map((item) => item.id).toList(),
      );
    });

    test('trims leading and trailing whitespace', () async {
      final normalResults = await searchService.search('rice');
      final paddedResults = await searchService.search('   rice   ');

      expect(
        paddedResults.map((item) => item.id).toList(),
        normalResults.map((item) => item.id).toList(),
      );
    });

    test('supports combined searchable text', () async {
      final results =
          await searchService.search('India Gate Basmati Rice 5 kg');

      expect(results, isNotEmpty);
      expect(results.first.id, 'RICE001');
    });

    test('returns no results for an unknown product', () async {
      final results =
          await searchService.search('product-that-does-not-exist');

      expect(results, isEmpty);
    });
  });
}