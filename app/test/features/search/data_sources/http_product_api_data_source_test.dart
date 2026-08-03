import 'package:app/features/search/data_sources/http_product_api_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const productsUrl = 'https://api.irya.test/products';

  group('HttpProductApiDataSource', () {
    test(
      'sends query and PIN code and parses a successful response',
      () async {
        final client = MockClient((request) async {
          expect(request.method, 'GET');
          expect(request.url.scheme, 'https');
          expect(request.url.host, 'api.irya.test');
          expect(request.url.path, '/products');

          expect(
            request.url.queryParameters['query'],
            'milk',
          );

          expect(
            request.url.queryParameters['pinCode'],
            '560037',
          );

          expect(
            request.headers['Accept'],
            'application/json',
          );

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

        final products = await dataSource.searchProducts(
          query: 'milk',
          pinCode: '560037',
        );

        expect(products.length, 1);

        final product = products.first;

        expect(product.id, 'MILK001');
        expect(product.category, 'Milk');
        expect(product.brand, 'Nandini');
        expect(product.name, 'Toned Milk');
        expect(product.quantity, '500 ml');
        expect(
          product.imageUrl,
          'https://example.com/milk.jpg',
        );

        expect(product.offers.length, 1);

        final offer = product.offers.first;

        expect(offer.retailerId, 'blinkit');
        expect(offer.mrp, 30.0);
        expect(offer.sellingPrice, 26.0);
        expect(offer.savings, 4.0);
        expect(offer.deliveryTime, '20 min');
        expect(offer.inStock, isTrue);
        expect(
          offer.productUrl,
          'https://example.com/deal',
        );

        client.close();
      },
    );

    test(
      'trims query and PIN code before sending request',
      () async {
        final client = MockClient((request) async {
          expect(
            request.url.queryParameters['query'],
            'milk',
          );

          expect(
            request.url.queryParameters['pinCode'],
            '560037',
          );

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

        final products = await dataSource.searchProducts(
          query: '   milk   ',
          pinCode: '   560037   ',
        );

        expect(products, isEmpty);

        client.close();
      },
    );

    test(
      'preserves existing products URI query parameters',
      () async {
        final client = MockClient((request) async {
          expect(
            request.url.queryParameters['version'],
            '1',
          );

          expect(
            request.url.queryParameters['query'],
            'rice',
          );

          expect(
            request.url.queryParameters['pinCode'],
            '560037',
          );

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
          productsUri: Uri.parse(
            '$productsUrl?version=1',
          ),
        );

        final products = await dataSource.searchProducts(
          query: 'rice',
          pinCode: '560037',
        );

        expect(products, isEmpty);

        client.close();
      },
    );

    test(
      'does not make HTTP request for an empty query',
      () async {
        var requestMade = false;

        final client = MockClient((request) async {
          requestMade = true;

          return http.Response(
            '{"products":[]}',
            200,
          );
        });

        final dataSource = HttpProductApiDataSource(
          client: client,
          productsUri: Uri.parse(productsUrl),
        );

        final products = await dataSource.searchProducts(
          query: '   ',
          pinCode: '560037',
        );

        expect(products, isEmpty);
        expect(requestMade, isFalse);

        client.close();
      },
    );

    test(
      'throws ProductApiException when PIN code is empty',
      () async {
        var requestMade = false;

        final client = MockClient((request) async {
          requestMade = true;

          return http.Response(
            '{"products":[]}',
            200,
          );
        });

        final dataSource = HttpProductApiDataSource(
          client: client,
          productsUri: Uri.parse(productsUrl),
        );

        expect(
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '   ',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('PIN code is required'),
            ),
          ),
        );

        expect(requestMade, isFalse);

        client.close();
      },
    );

    test(
      'returns an empty list when products is empty',
      () async {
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

        final products = await dataSource.searchProducts(
          query: 'milk',
          pinCode: '560037',
        );

        expect(products, isEmpty);

        client.close();
      },
    );

    test(
      'throws ProductApiException for non-success status',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('500'),
            ),
          ),
        );

        client.close();
      },
    );

    test(
      'throws ProductApiException for invalid JSON',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('invalid JSON'),
            ),
          ),
        );

        client.close();
      },
    );

    test(
      'throws ProductApiException when response is not an object',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('invalid response'),
            ),
          ),
        );

        client.close();
      },
    );

    test(
      'throws ProductApiException when products list is missing',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('products list'),
            ),
          ),
        );

        client.close();
      },
    );

    test(
      'throws ProductApiException for malformed product data',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('invalid product data'),
            ),
          ),
        );

        client.close();
      },
    );

    test(
      'throws ProductApiException when a product is not an object',
      () async {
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
          () => dataSource.searchProducts(
            query: 'milk',
            pinCode: '560037',
          ),
          throwsA(
            isA<ProductApiException>().having(
              (error) => error.message,
              'message',
              contains('invalid product data'),
            ),
          ),
        );

        client.close();
      },
    );
  });
}