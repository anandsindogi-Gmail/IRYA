import 'package:app/core/data/retailer_registry.dart';
import 'package:app/features/search/models/grocery_item.dart';
import 'package:app/features/search/models/retailer_offer.dart';

class ComparisonService {
  const ComparisonService._();

  static List<RetailerOffer> eligibleOffers(GroceryItem item) {
    final offers = item.offers.where((offer) {
      final retailer = RetailerRegistry.findById(offer.retailerId);

      return retailer != null &&
          retailer.isAvailable &&
          offer.inStock;
    }).toList();

    offers.sort((a, b) {
      final aPrice = a.sellingPrice;
      final bPrice = b.sellingPrice;

      if (aPrice == null && bPrice == null) {
        return 0;
      }

      if (aPrice == null) {
        return 1;
      }

      if (bPrice == null) {
        return -1;
      }

      return aPrice.compareTo(bPrice);
    });

    return offers;
  }

  static double? lowestPrice(List<RetailerOffer> offers) {
    for (final offer in offers) {
      if (offer.sellingPrice != null) {
        return offer.sellingPrice;
      }
    }

    return null;
  }

  static bool isBestPrice(
    RetailerOffer offer,
    double? lowestPrice,
  ) {
    if (lowestPrice == null || offer.sellingPrice == null) {
      return false;
    }

    return offer.sellingPrice == lowestPrice;
  }
}