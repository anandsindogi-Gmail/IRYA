class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'IRYA_API_BASE_URL',
    defaultValue: '',
  );

  static bool get hasApiBaseUrl => apiBaseUrl.trim().isNotEmpty;

  static Uri get productsUri {
    if (!hasApiBaseUrl) {
      throw const AppConfigException(
        'IRYA_API_BASE_URL is not configured.',
      );
    }

    final baseUri = Uri.tryParse(apiBaseUrl.trim());

    if (baseUri == null ||
        !baseUri.hasScheme ||
        !baseUri.hasAuthority ||
        (baseUri.scheme != 'http' && baseUri.scheme != 'https')) {
      throw const AppConfigException(
        'IRYA_API_BASE_URL must be a valid HTTP or HTTPS URL.',
      );
    }

    final normalizedPath = baseUri.path.endsWith('/')
        ? baseUri.path
        : '${baseUri.path}/';

    return baseUri.replace(
      path: '${normalizedPath}products',
    );
  }

  const AppConfig._();
}

class AppConfigException implements Exception {
  final String message;

  const AppConfigException(this.message);

  @override
  String toString() => 'AppConfigException: $message';
}