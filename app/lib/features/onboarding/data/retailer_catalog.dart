import 'package:app/core/models/retailer.dart';

class RetailerCatalog {
  RetailerCatalog._();

  static final Map<String, Retailer> retailers = {
    'amazon': const Retailer(
      id: 'amazon',
      name: 'Amazon',
      logo: 'assets/logos/amazon.png',
      isAvailable: true,
    ),
    'flipkart': const Retailer(
      id: 'flipkart',
      name: 'Flipkart',
      logo: 'assets/logos/flipkart.png',
      isAvailable: true,
    ),
    'blinkit': const Retailer(
      id: 'blinkit',
      name: 'Blinkit',
      logo: 'assets/logos/blinkit.png',
      isAvailable: true,
    ),
    'zepto': const Retailer(
      id: 'zepto',
      name: 'Zepto',
      logo: 'assets/logos/zepto.png',
      isAvailable: true,
    ),
    'bigbasket': const Retailer(
      id: 'bigbasket',
      name: 'BigBasket',
      logo: 'assets/logos/bigbasket.png',
      isAvailable: true,
    ),
    'jiomart': const Retailer(
      id: 'jiomart',
      name: 'JioMart',
      logo: 'assets/logos/jiomart.png',
      isAvailable: true,
    ),
  };

  static Retailer? byId(String id) {
    return retailers[id];
  }
}