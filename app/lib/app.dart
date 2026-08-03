import 'package:app/core/config/app_config.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/onboarding/data/pin_service.dart';
import 'package:app/features/onboarding/screens/pin_entry_screen.dart';
import 'package:app/features/search/data_sources/http_product_api_data_source.dart';
import 'package:app/features/search/repositories/api_product_repository.dart';
import 'package:app/features/search/repositories/mock_product_repository.dart';
import 'package:app/features/search/repositories/product_repository.dart';
import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class IryaApp extends StatefulWidget {
  const IryaApp({super.key});

  @override
  State<IryaApp> createState() => _IryaAppState();
}

class _IryaAppState extends State<IryaApp> {
  late final http.Client? _httpClient;
  late final ProductSearchService _productSearchService;

  @override
  void initState() {
    super.initState();

    final ProductRepository productRepository;

    if (AppConfig.hasApiBaseUrl) {
      _httpClient = http.Client();

      final dataSource = HttpProductApiDataSource(
        client: _httpClient!,
        productsUri: AppConfig.productsUri,
      );

      productRepository = ApiProductRepository(
        dataSource: dataSource,
      );
    } else {
      _httpClient = null;
      productRepository = const MockProductRepository();
    }

    _productSearchService = ProductSearchService(
      productRepository: productRepository,
    );
  }

  @override
  void dispose() {
    _httpClient?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IRYA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: PinEntryScreen(
        pinService: PinService(),
        productSearchService: _productSearchService,
      ),
    );
  }
}