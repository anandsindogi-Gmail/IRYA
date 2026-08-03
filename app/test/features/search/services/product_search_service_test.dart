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
      final results = await searchService.search(
        query: '',
        pinCode: '560037',
      );

      expect(results, isEmpty);
    });

    test('returns empty results for a whitespace-only query', () async {
      final results = await searchService.search(
        query: '   ',
        pinCode: '560037',
      );

      expect(results, isEmpty);
    });

    test('returns empty results when PIN code is empty', () async {
      final results = await searchService.search(
        query: 'milk',
        pinCode: '',
      );

      expect(results, isEmpty);
    });

    test('returns empty results when PIN code is whitespace only', () async {
      final results = await searchService.search(
        query: 'milk',
        pinCode: '   ',
      );

      expect(results, isEmpty);
    });

    test('searches by category', () async {
      final results = await searchService.search(
        query: 'milk',
        pinCode: '560037',
      );

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.category.toLowerCase().contains('milk'),
        ),
        isTrue,
      );
    });

    test('searches by brand', () async {
      final results = await searchService.search(
        query: 'Fortune',
        pinCode: '560037',
      );

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.brand.toLowerCase() == 'fortune',
        ),
        isTrue,
      );
    });

    test('searches by product name', () async {
      final results = await searchService.search(
        query: 'Basmati',
        pinCode: '560037',
      );

      expect(results, isNotEmpty);
      expect(
        results.any(
          (item) => item.name.toLowerCase().contains('basmati'),
        ),
        isTrue,
      );
    });

    test('searches by quantity', () async {
      final results = await searchService.search(
        query: '5 kg',
        pinCode: '560037',
      );

      expect(results, isNotEmpty);
      expect(
        results.every(
          (item) => item.quantity.toLowerCase().contains('5 kg'),
        ),
        isTrue,
      );
    });

    test('search is case insensitive', () async {
      final lowerCaseResults = await searchService.search(
        query: 'milk',
        pinCode: '560037',
      );

      final upperCaseResults = await searchService.search(
        query: 'MILK',
        pinCode: '560037',
      );

      expect(
        upperCaseResults.map((item) => item.id).toList(),
        lowerCaseResults.map((item) => item.id).toList(),
      );
    });

    test('trims leading and trailing query whitespace', () async {
      final normalResults = await searchService.search(
        query: 'rice',
        pinCode: '560037',
      );

      final paddedResults = await searchService.search(
        query: '   rice   ',
        pinCode: '560037',
      );

      expect(
        paddedResults.map((item) => item.id).toList(),
        normalResults.map((item) => item.id).toList(),
      );
    });

    test('supports combined searchable text', () async {
      final results = await searchService.search(
        query: 'India Gate Basmati Rice 5 kg',
        pinCode: '560037',
      );

      expect(results, isNotEmpty);
      expect(results.first.id, 'RICE001');
    });

    test('returns no results for an unknown product', () async {
      final results = await searchService.search(
        query: 'product-that-does-not-exist',
        pinCode: '560037',
      );

      expect(results, isEmpty);
    });
  });
}