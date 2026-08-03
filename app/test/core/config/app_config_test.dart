import 'package:app/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig', () {
    test(
      'reports whether an API base URL is configured',
      () {
        expect(
          AppConfig.hasApiBaseUrl,
          AppConfig.apiBaseUrl.trim().isNotEmpty,
        );
      },
    );

    test(
      'throws AppConfigException when API base URL is not configured',
      () {
        if (AppConfig.hasApiBaseUrl) {
          return;
        }

        expect(
          () => AppConfig.productsUri,
          throwsA(
            isA<AppConfigException>().having(
              (error) => error.message,
              'message',
              contains('IRYA_API_BASE_URL is not configured'),
            ),
          ),
        );
      },
    );

    test(
      'builds products URI when API base URL is configured',
      () {
        if (!AppConfig.hasApiBaseUrl) {
          return;
        }

        final productsUri = AppConfig.productsUri;

        expect(
          productsUri.scheme == 'http' ||
              productsUri.scheme == 'https',
          isTrue,
        );

        expect(productsUri.hasAuthority, isTrue);
        expect(productsUri.path.endsWith('/products'), isTrue);
      },
    );
  });
}