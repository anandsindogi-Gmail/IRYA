import 'package:app/core/models/retailer.dart';

class RetailerRegistry {
  static const Retailer blinkit = Retailer(
    id: 'blinkit',
    name: 'Blinkit',
    logo: '',
    isAvailable: true,
  );

  static const Retailer zepto = Retailer(
    id: 'zepto',
    name: 'Zepto',
    logo: '',
    isAvailable: true,
  );

  static const Retailer amazonFresh = Retailer(
    id: 'amazon_fresh',
    name: 'Amazon Fresh',
    logo: '',
    isAvailable: true,
  );

  static const Retailer jioMart = Retailer(
    id: 'jiomart',
    name: 'JioMart',
    logo: '',
    isAvailable: true,
  );

  static const Retailer instamart = Retailer(
    id: 'instamart',
    name: 'Swiggy Instamart',
    logo: '',
    isAvailable: true,
  );

  static const Retailer bigBasket = Retailer(
    id: 'bigbasket',
    name: 'BigBasket',
    logo: '',
    isAvailable: true,
  );

  static const List<Retailer> all = [
    blinkit,
    zepto,
    amazonFresh,
    jioMart,
    instamart,
    bigBasket,
  ];

  static Retailer? findById(String retailerId) {
    for (final retailer in all) {
      if (retailer.id == retailerId) {
        return retailer;
      }
    }

    return null;
  }

  static List<Retailer> get available {
    return all.where((retailer) => retailer.isAvailable).toList();
  }
}