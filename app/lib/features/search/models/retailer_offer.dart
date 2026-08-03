class RetailerOffer {
  final String retailerId;

  final double? mrp;
  final double? sellingPrice;
  final double? savings;

  final String? deliveryTime;
  final bool inStock;

  final String productUrl;

  const RetailerOffer({
    required this.retailerId,
    this.mrp,
    this.sellingPrice,
    this.savings,
    this.deliveryTime,
    required this.inStock,
    required this.productUrl,
  });
}