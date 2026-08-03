import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/onboarding/data/pin_service.dart';
import 'package:app/features/onboarding/screens/pin_entry_screen.dart';
import 'package:app/features/search/repositories/mock_product_repository.dart';
import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter/material.dart';

class IryaApp extends StatelessWidget {
  const IryaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const productRepository = MockProductRepository();

    const productSearchService = ProductSearchService(
      productRepository: productRepository,
    );

    return MaterialApp(
      title: 'IRYA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: PinEntryScreen(
        pinService: PinService(),
        productSearchService: productSearchService,
      ),
    );
  }
}