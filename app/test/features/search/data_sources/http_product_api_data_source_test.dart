import 'package:app/features/search/data_sources/http_product_api_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const productsUrl = 'https://api.irya.test/products';

  group('HttpProductApiDataSource', () {
    test('fetches and parses products from a successful response', () async {
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.toString(), productsUrl);
        expect(request.headers['Accept'], 'application/json');

        return http.Response(
          '''
          {
            "products": [
              {
                "id": "MILK001",
                "category": "Milk",
                "brand": "Nandini",
                "name": "Toned Milk",
                "quantity": "500 ml",
                "imageUrl": "https://example.com/milk.jpg",
                "offers": [
                  {
                    "retailerId": "blinkit",
                    "mrp": 30,
                    "sellingPrice": 26,
                    "savings": 4,
                    "deliveryTime": "20 min",
                    "inStock": true,
                    "productUrl": "https://example.com/deal"
                  }
                ]
              }
            ]
          }
          ''',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      final products = await dataSource.fetchProducts();

      expect(products.length, 1);

      final product = products.first;

      expect(product.id, 'MILK001');
      expect(product.category, 'Milk');
      expect(product.brand, 'Nandini');
      expect(product.name, 'Toned Milk');
      expect(product.quantity, '500 ml');
      expect(product.imageUrl, 'https://example.com/milk.jpg');

      expect(product.offers.length, 1);

      final offer = product.offers.first;

      expect(offer.retailerId, 'blinkit');
      expect(offer.mrp, 30.0);
      expect(offer.sellingPrice, 26.0);
      expect(offer.savings, 4.0);
      expect(offer.deliveryTime, '20 min');
      expect(offer.inStock, isTrue);
      expect(offer.productUrl, 'https://example.com/deal');

      client.close();
    });

    test('returns an empty list when products is empty', () async {
      final client = MockClient((request) async {
        return http.Response(
          '{"products":[]}',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      final products = await dataSource.fetchProducts();

      expect(products, isEmpty);

      client.close();
    });

    test('throws ProductApiException for non-success status', () async {
      final client = MockClient((request) async {
        return http.Response(
          '{"message":"Server error"}',
          500,
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('500'),
          ),
        ),
      );

      client.close();
    });

    test('throws ProductApiException for invalid JSON', () async {
      final client = MockClient((request) async {
        return http.Response(
          'not-json',
          200,
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('invalid JSON'),
          ),
        ),
      );

      client.close();
    });

    test('throws ProductApiException when response is not an object', () async {
      final client = MockClient((request) async {
        return http.Response(
          '[]',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('invalid response'),
          ),
        ),
      );

      client.close();
    });

    test('throws ProductApiException when products list is missing', () async {
      final client = MockClient((request) async {
        return http.Response(
          '{"data":[]}',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('products list'),
          ),
        ),
      );

      client.close();
    });

    test('throws ProductApiException for malformed product data', () async {
      final client = MockClient((request) async {
        return http.Response(
          '''
          {
            "products": [
              {
                "category": "Milk",
                "brand": "Nandini",
                "name": "Toned Milk",
                "quantity": "500 ml"
              }
            ]
          }
          ''',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('invalid product data'),
          ),
        ),
      );

      client.close();
    });

    test('throws ProductApiException when a product is not an object', () async {
      final client = MockClient((request) async {
        return http.Response(
          '''
          {
            "products": [
              "invalid-product"
            ]
          }
          ''',
          200,
          headers: {
            'content-type': 'application/json',
          },
        );
      });

      final dataSource = HttpProductApiDataSource(
        client: client,
        productsUri: Uri.parse(productsUrl),
      );

      expect(
        () => dataSource.fetchProducts(),
        throwsA(
          isA<ProductApiException>().having(
            (error) => error.message,
            'message',
            contains('invalid product data'),
          ),
        ),
      );

      client.close();
    });
  });
}