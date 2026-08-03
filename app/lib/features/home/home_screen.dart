import 'package:app/core/data/retailer_registry.dart';
import 'package:app/core/models/retailer.dart';
import 'package:app/core/models/user_context.dart';
import 'package:app/features/compare/services/comparison_service.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/models/retailer_offer.dart';
import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  final UserContext userContext;
  final ProductSearchService productSearchService;

  const HomeScreen({
    super.key,
    required this.userContext,
    required this.productSearchService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  List<GroceryItem> _results = [];

  bool _isSearching = false;
  String? _searchError;

  int _searchRequestId = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String value) async {
    final requestId = ++_searchRequestId;
    final query = value.trim();

    if (query.isEmpty) {
      setState(() {
        _results = [];
        _isSearching = false;
        _searchError = null;
      });

      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      final results = await widget.productSearchService.search(
        query: query,
        pinCode: widget.userContext.pinCode,
      );

      if (!mounted || requestId != _searchRequestId) {
        return;
      }

      setState(() {
        _results = results;
        _isSearching = false;
      });
    } catch (_) {
      if (!mounted || requestId != _searchRequestId) {
        return;
      }

      setState(() {
        _results = [];
        _isSearching = false;
        _searchError = 'Unable to load products. Please try again.';
      });
    }
  }

  Retailer? _getRetailer(String retailerId) {
    return RetailerRegistry.findById(retailerId);
  }

  Future<void> _openDeal(RetailerOffer offer) async {
    final productUrl = offer.productUrl.trim();

    if (productUrl.isEmpty) {
      return;
    }

    final uri = Uri.tryParse(productUrl);

    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      _showMessage('This deal link is unavailable.');
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        _showMessage('Unable to open this deal.');
      }
    } catch (_) {
      _showMessage('Unable to open this deal.');
    }
  }

  void _showMessage(String message) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userContext = widget.userContext;

    return Scaffold(
      appBar: AppBar(
        title: const Text('IRYA'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Deliver to',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${userContext.locality}, ${userContext.city}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Change'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                onChanged: _search,
                decoration: InputDecoration(
                  hintText: 'Search milk, rice, atta...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _isSearching
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _buildSearchContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchContent() {
    if (_searchError != null) {
      return Center(
        child: Text(
          _searchError!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      );
    }

    if (_results.isEmpty) {
      return _emptyState();
    }

    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final item = _results[index];

        return _productCard(item);
      },
    );
  }

  Widget _emptyState() {
    if (_controller.text.trim().isEmpty) {
      return const Center(
        child: Text(
          'Search for a grocery product to compare prices',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      );
    }

    if (_isSearching) {
      return const SizedBox.shrink();
    }

    return const Center(
      child: Text(
        'No products found',
        style: TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _productCard(GroceryItem item) {
    final offers = ComparisonService.eligibleOffers(item);
    final lowestPrice = ComparisonService.lowestPrice(offers);

    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.displayName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 4),
            if (offers.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Currently unavailable',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )
            else
              ...offers.map(
                (offer) => _retailerRow(
                  offer,
                  isBestPrice: ComparisonService.isBestPrice(
                    offer,
                    lowestPrice,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _retailerRow(
    RetailerOffer offer, {
    required bool isBestPrice,
  }) {
    final retailer = _getRetailer(offer.retailerId);

    final retailerName = retailer?.name ?? offer.retailerId;
    final logoUrl = retailer?.logo ?? '';
    final hasDealUrl = offer.productUrl.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 42,
            height: 42,
            child: _retailerLogo(
              logoUrl: logoUrl,
              retailerName: retailerName,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        retailerName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (isBestPrice) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.green.shade300,
                          ),
                        ),
                        child: Text(
                          'Best Price',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (offer.mrp != null)
                      Text(
                        'MRP ₹${offer.mrp!.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    if (offer.savings != null && offer.savings! > 0)
                      Text(
                        'Save ₹${offer.savings!.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (offer.deliveryTime != null)
                      Text(
                        offer.deliveryTime!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    if (hasDealUrl)
                      TextButton(
                        onPressed: () => _openDeal(offer),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'View Deal',
                          style: TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          offer.sellingPrice == null
              ? const Text(
                  'Price unavailable',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                )
              : Text(
                  '₹${offer.sellingPrice!.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isBestPrice
                        ? Colors.green.shade800
                        : null,
                  ),
                ),
        ],
      ),
    );
  }

  Widget _retailerLogo({
    required String logoUrl,
    required String retailerName,
  }) {
    if (logoUrl.isEmpty) {
      return const Icon(Icons.store);
    }

    return Image.network(
      logoUrl,
      fit: BoxFit.contain,
      semanticLabel: '$retailerName logo',
      errorBuilder: (_, __, ___) {
        return const Icon(Icons.store);
      },
    );
  }
}