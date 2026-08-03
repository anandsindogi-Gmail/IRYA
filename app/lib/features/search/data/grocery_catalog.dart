import '../models/grocery_item.dart';
import '../models/retailer_offer.dart';

class GroceryCatalog {
  static final List<GroceryItem> items = [
    // ============================================================
    // MILK
    // ============================================================

    GroceryItem(
      id: 'MILK001',
      category: 'Milk',
      brand: 'Nandini',
      name: 'Toned Milk',
      quantity: '500 ml',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 30,
          sellingPrice: 26,
          savings: 4,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 30,
          sellingPrice: 26,
          savings: 4,
          deliveryTime: '22 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 30,
          sellingPrice: 26,
          savings: 4,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'jiomart',
          mrp: 35,
          sellingPrice: 22,
          savings: 13,
          deliveryTime: '30 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'instamart',
          mrp: 30,
          sellingPrice: 24,
          savings: 6,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 35,
          sellingPrice: 35,
          savings: 0,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    GroceryItem(
      id: 'MILK002',
      category: 'Milk',
      brand: 'Amul',
      name: 'Taaza Milk',
      quantity: '500 ml',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 30,
          sellingPrice: 28,
          savings: 2,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 30,
          sellingPrice: 29,
          savings: 1,
          deliveryTime: '22 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 30,
          sellingPrice: 28,
          savings: 2,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 30,
          sellingPrice: 30,
          savings: 0,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    // ============================================================
    // RICE
    // ============================================================

    GroceryItem(
      id: 'RICE001',
      category: 'Rice',
      brand: 'India Gate',
      name: 'Basmati Rice',
      quantity: '5 kg',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 850,
          sellingPrice: 699,
          savings: 151,
          deliveryTime: '25 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 850,
          sellingPrice: 675,
          savings: 175,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'jiomart',
          mrp: 850,
          sellingPrice: 649,
          savings: 201,
          deliveryTime: '35 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 850,
          sellingPrice: 689,
          savings: 161,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    GroceryItem(
      id: 'RICE002',
      category: 'Rice',
      brand: 'Daawat',
      name: 'Rozana Basmati Rice',
      quantity: '5 kg',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 700,
          sellingPrice: 599,
          savings: 101,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 700,
          sellingPrice: 579,
          savings: 121,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'instamart',
          mrp: 700,
          sellingPrice: 615,
          savings: 85,
          deliveryTime: '25 min',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    // ============================================================
    // ATTA
    // ============================================================

    GroceryItem(
      id: 'ATTA001',
      category: 'Atta',
      brand: 'Aashirvaad',
      name: 'Whole Wheat Atta',
      quantity: '5 kg',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 310,
          sellingPrice: 285,
          savings: 25,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 310,
          sellingPrice: 279,
          savings: 31,
          deliveryTime: '22 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'jiomart',
          mrp: 310,
          sellingPrice: 269,
          savings: 41,
          deliveryTime: '30 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 310,
          sellingPrice: 289,
          savings: 21,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    GroceryItem(
      id: 'ATTA002',
      category: 'Atta',
      brand: 'Fortune',
      name: 'Chakki Fresh Atta',
      quantity: '5 kg',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 290,
          sellingPrice: 265,
          savings: 25,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 290,
          sellingPrice: 255,
          savings: 35,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'instamart',
          mrp: 290,
          sellingPrice: 269,
          savings: 21,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    // ============================================================
    // COOKING OIL
    // ============================================================

    GroceryItem(
      id: 'OIL001',
      category: 'Cooking Oil',
      brand: 'Fortune',
      name: 'Sunlite Refined Sunflower Oil',
      quantity: '1 L',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 165,
          sellingPrice: 149,
          savings: 16,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 165,
          sellingPrice: 145,
          savings: 20,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'jiomart',
          mrp: 165,
          sellingPrice: 139,
          savings: 26,
          deliveryTime: '30 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 165,
          sellingPrice: 152,
          savings: 13,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    GroceryItem(
      id: 'OIL002',
      category: 'Cooking Oil',
      brand: 'Saffola',
      name: 'Gold Edible Oil',
      quantity: '1 L',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 210,
          sellingPrice: 189,
          savings: 21,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 210,
          sellingPrice: 184,
          savings: 26,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'instamart',
          mrp: 210,
          sellingPrice: 195,
          savings: 15,
          deliveryTime: '25 min',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    // ============================================================
    // EGGS
    // ============================================================

    GroceryItem(
      id: 'EGGS001',
      category: 'Eggs',
      brand: 'Eggoz',
      name: 'Farm Fresh Eggs',
      quantity: '12 pcs',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'blinkit',
          mrp: 120,
          sellingPrice: 105,
          savings: 15,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'zepto',
          mrp: 120,
          sellingPrice: 99,
          savings: 21,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'instamart',
          mrp: 120,
          sellingPrice: 109,
          savings: 11,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 120,
          sellingPrice: 102,
          savings: 18,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),

    GroceryItem(
      id: 'EGGS002',
      category: 'Eggs',
      brand: 'Fresho',
      name: 'Farm Eggs',
      quantity: '6 pcs',
      imageUrl: '',
      offers: [
        RetailerOffer(
          retailerId: 'bigbasket',
          mrp: 65,
          sellingPrice: 58,
          savings: 7,
          deliveryTime: 'Tomorrow',
          inStock: true,
          productUrl: '',
        ),
        RetailerOffer(
          retailerId: 'amazon_fresh',
          mrp: 65,
          sellingPrice: 60,
          savings: 5,
          deliveryTime: 'Today',
          inStock: true,
          productUrl: '',
        ),
      ],
    ),
  ];
}