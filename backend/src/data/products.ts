export interface ProductOffer {
    retailerId: string;
    mrp: number;
    sellingPrice: number;
    savings: number;
    deliveryTime: string;
    inStock: boolean;
    productUrl: string;
  }
  
  export interface Product {
    id: string;
    category: string;
    brand: string;
    name: string;
    quantity: string;
    imageUrl: string;
    offers: ProductOffer[];
  }
  
  export const products: Product[] = [
    {
      id: 'MILK001',
      category: 'Milk',
      brand: 'Nandini',
      name: 'Toned Milk',
      quantity: '500 ml',
      imageUrl: 'https://example.com/milk.jpg',
      offers: [
        {
          retailerId: 'blinkit',
          mrp: 30,
          sellingPrice: 26,
          savings: 4,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: 'https://example.com/blinkit/milk',
        },
        {
          retailerId: 'zepto',
          mrp: 30,
          sellingPrice: 28,
          savings: 2,
          deliveryTime: '15 min',
          inStock: true,
          productUrl: 'https://example.com/zepto/milk',
        },
      ],
    },
    {
      id: 'RICE001',
      category: 'Rice',
      brand: 'India Gate',
      name: 'Basmati Rice',
      quantity: '5 kg',
      imageUrl: 'https://example.com/rice.jpg',
      offers: [
        {
          retailerId: 'blinkit',
          mrp: 650,
          sellingPrice: 599,
          savings: 51,
          deliveryTime: '25 min',
          inStock: true,
          productUrl: 'https://example.com/blinkit/rice',
        },
        {
          retailerId: 'zepto',
          mrp: 650,
          sellingPrice: 620,
          savings: 30,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: 'https://example.com/zepto/rice',
        },
      ],
    },
    {
      id: 'OIL001',
      category: 'Cooking Oil',
      brand: 'Fortune',
      name: 'Sunflower Oil',
      quantity: '1 litre',
      imageUrl: 'https://example.com/oil.jpg',
      offers: [
        {
          retailerId: 'blinkit',
          mrp: 160,
          sellingPrice: 145,
          savings: 15,
          deliveryTime: '20 min',
          inStock: true,
          productUrl: 'https://example.com/blinkit/oil',
        },
      ],
    },
  ];