class Product {
  final String id;
  final String name;
  final String origin;
  final String roastLevel;
  final double price;
  final double originalPrice;
  final double rating;
  final int reviewCount;
  final String chicory;
  final String notes;
  final bool isArtisanal;
  final String description;
  final String imageUrl;
  final List<String> sizes;
  final List<String> grinds;

  const Product({
    required this.id,
    required this.name,
    required this.origin,
    required this.roastLevel,
    required this.price,
    this.originalPrice = 0,
    required this.rating,
    required this.reviewCount,
    this.chicory = '20%',
    this.notes = '',
    this.isArtisanal = true,
    required this.description,
    required this.imageUrl,
    this.sizes = const ['250g', '500g', '1kg'],
    this.grinds = const ['Fine Grind', 'Coarse', 'Whole Bean'],
  });
}

final List<Product> sampleProducts = [
  // --- Original 10 Items ---
  Product(
    id: '1',
    name: 'Navira Coorg Arabica Peaberry',
    origin: 'Coorg Estates',
    roastLevel: 'Medium-Dark',
    price: 415,
    originalPrice: 575,
    rating: 4.9,
    reviewCount: 142,
    chicory: '0%',
    notes: 'Cocoa, Nutty, Berry',
    isArtisanal: true,
    description:
        'Premium single-origin Coorg Arabica Cherry Peaberry roasted coffee beans. Sourced directly from shade-grown high-altitude estates in Coorg.',
    imageUrl:
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Bean', 'Fine Grind', 'Coarse'],
  ),
  Product(
    id: '2',
    name: 'Navira Coorg Filter Coffee (80:20)',
    origin: 'Coorg',
    roastLevel: 'Dark Roast',
    price: 320,
    originalPrice: 460,
    rating: 4.8,
    reviewCount: 198,
    chicory: '20%',
    notes: 'Bold, Creamy, Dark Cocoa',
    isArtisanal: true,
    description:
        'Authentic South Indian Filter Coffee Powder with 80% Arabica & Robusta coffee blend and 20% premium roasted chicory for the perfect decoction.',
    imageUrl:
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Fine Filter Grind', 'Medium Grind'],
  ),
  Product(
    id: '3',
    name: 'Navira Coorg Robusta Extra Bold',
    origin: 'Coorg Valley',
    roastLevel: 'Dark Roast',
    price: 380,
    originalPrice: 480,
    rating: 4.7,
    reviewCount: 89,
    chicory: '0%',
    notes: 'Smoky, Dark Chocolate, Intense',
    isArtisanal: true,
    description:
        '100% Pure Coorg Robusta Cherry roasted coffee beans. Delivers a rich, thick crema with high caffeine content for an invigorating morning brew.',
    imageUrl:
        'https://images.unsplash.com/photo-1611854779393-1b2da9d400fe?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Bean', 'Fine Grind'],
  ),
  Product(
    id: '4',
    name: 'Navira Organic Green Coffee Beans',
    origin: 'Madikeri, Coorg',
    roastLevel: 'Unroasted Raw',
    price: 350,
    originalPrice: 450,
    rating: 4.6,
    reviewCount: 76,
    chicory: '0%',
    notes: 'Herbal, Fresh, Mild Citrus',
    isArtisanal: true,
    description:
        'Unroasted 100% natural organic green coffee beans rich in Chlorogenic acid (CGA). Ideal for wellness, weight management, and antioxidant boosts.',
    imageUrl:
        'https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Raw Beans', 'Crushed Powder'],
  ),
  Product(
    id: '5',
    name: 'Navira Belgian Chocolate Instant Coffee',
    origin: 'Coorg Craft Series',
    roastLevel: 'Medium Roast',
    price: 285,
    originalPrice: 380,
    rating: 4.9,
    reviewCount: 210,
    chicory: '0%',
    notes: 'Rich Belgian Cocoa, Smooth',
    isArtisanal: true,
    description:
        'Infused gourmet instant coffee featuring premium freeze-dried Coorg coffee crystals with natural rich Belgian dark chocolate flavor.',
    imageUrl:
        'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=600&q=80',
    sizes: ['60g Jar', '120g Pack'],
    grinds: ['Instant Granules'],
  ),
  Product(
    id: '6',
    name: 'Navira Almond Roasted Instant Coffee',
    origin: 'Coorg Craft Series',
    roastLevel: 'Medium Roast',
    price: 285,
    originalPrice: 380,
    rating: 4.8,
    reviewCount: 165,
    chicory: '0%',
    notes: 'Toasted Almond, Creamy',
    isArtisanal: true,
    description:
        'Delectable blend of premium instant Coorg coffee infused with natural roasted almond essence. Perfect hot or ice-chilled.',
    imageUrl:
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&q=80',
    sizes: ['60g Jar', '120g Pack'],
    grinds: ['Instant Granules'],
  ),
  Product(
    id: '7',
    name: 'Navira Spiced Cardamom Coffee',
    origin: 'Coorg Spices',
    roastLevel: 'Medium-Dark',
    price: 490,
    originalPrice: 580,
    rating: 4.7,
    reviewCount: 112,
    chicory: '15%',
    notes: 'Green Cardamom, Aromatic Spice',
    isArtisanal: true,
    description:
        'Handcrafted Coorg coffee powder infused with freshly ground organic green cardamom seeds from the high-range spice gardens of Western Ghats.',
    imageUrl:
        'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=600&q=80',
    sizes: ['250g', '500g'],
    grinds: ['Fine Grind'],
  ),
  Product(
    id: '8',
    name: 'Navira Monsooned Malabar AA',
    origin: 'Malabar Coast',
    roastLevel: 'Dark Roast',
    price: 520,
    originalPrice: 650,
    rating: 4.8,
    reviewCount: 95,
    chicory: '0%',
    notes: 'Mellow, Earthy, Low Acid',
    isArtisanal: true,
    description:
        'Exotic monsooned coffee beans exposed to monsoon winds on the Malabar coast. Naturally aged to yield a smooth, low-acid, velvety cup.',
    imageUrl:
        'https://images.unsplash.com/photo-1497636577773-f1231844b336?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Bean', 'Medium Grind', 'Coarse'],
  ),
  Product(
    id: '9',
    name: 'Navira Chocolate Coffee Drinking Powder',
    origin: 'Coorg Blend',
    roastLevel: 'Light Cocoa',
    price: 390,
    originalPrice: 490,
    rating: 4.9,
    reviewCount: 178,
    chicory: '0%',
    notes: 'Sweet Chocolate, Coffee Punch',
    isArtisanal: true,
    description:
        'Coorg special drinking chocolate powder blended with fine micro-ground estate coffee. Mix with hot or cold milk for an indulgent mocha drink.',
    imageUrl:
        'https://images.unsplash.com/photo-1578899952107-9c390f1af1b7?w=600&q=80',
    sizes: ['250g Tin', '500g Pack'],
    grinds: ['Drinking Powder'],
  ),
  Product(
    id: '10',
    name: 'Navira High-Altitude Nilgiri Single Estate',
    origin: 'Nilgiris',
    roastLevel: 'Light Roast',
    price: 680,
    originalPrice: 820,
    rating: 4.9,
    reviewCount: 54,
    chicory: '0%',
    notes: 'Bright Citrus, Floral Honey',
    isArtisanal: true,
    description:
        'Ultra-premium light roast single-estate Arabica grown above 5,000 ft in Nilgiri hills. Crisp acidity with sweet citrus notes.',
    imageUrl:
        'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=600&q=80',
    sizes: ['250g', '500g'],
    grinds: ['Whole Bean', 'Pour Over Grind'],
  ),

  // --- 10 NEW Distinct Robusta & Specialty Coorg Items ---
  Product(
    id: '11',
    name: 'Navira Coorg Robusta Parchment AB',
    origin: 'Suntikoppa, Coorg',
    roastLevel: 'Medium Roast',
    price: 395,
    originalPrice: 495,
    rating: 4.8,
    reviewCount: 67,
    chicory: '0%',
    notes: 'Roasted Walnut, Woody, Full Body',
    isArtisanal: true,
    description:
        'Washed Robusta Parchment AB grade beans grown under tropical tree canopy in Suntikoppa. Clean cup with zero harshness.',
    imageUrl:
        'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Bean', 'Fine Grind', 'Espresso Grind'],
  ),
  Product(
    id: '12',
    name: 'Navira Royal Coorg Robusta Peaberry',
    origin: 'Somwarpet, Coorg',
    roastLevel: 'Dark Roast',
    price: 430,
    originalPrice: 540,
    rating: 4.9,
    reviewCount: 88,
    chicory: '0%',
    notes: 'Dark Caramel, Bittersweet Chocolate',
    isArtisanal: true,
    description:
        'Rare, hand-sorted round peaberry Robusta beans harvested from older shade trees in Somwarpet estate. Delivers an exceptionally dense crema.',
    imageUrl:
        'https://images.unsplash.com/photo-1507133750040-4a8f57021571?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Bean', 'Fine Filter Grind'],
  ),
  Product(
    id: '13',
    name: 'Navira Dark Knight Robusta Espresso Roast',
    origin: 'Coorg Plantations',
    roastLevel: 'French Dark Roast',
    price: 360,
    originalPrice: 450,
    rating: 4.7,
    reviewCount: 115,
    chicory: '0%',
    notes: 'Heavy Crema, Smoky Oak, Molasses',
    isArtisanal: false,
    description:
        'French roasted heavy-bodied Robusta blend specially crafted for espresso machines and Moka pots. High intensity punch.',
    imageUrl:
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Espresso Fine', 'Moka Pot Grind', 'Whole Bean'],
  ),
  Product(
    id: '14',
    name: 'Navira Honey Processed Coorg Robusta',
    origin: 'Kutta, South Coorg',
    roastLevel: 'Medium Roast',
    price: 460,
    originalPrice: 580,
    rating: 4.9,
    reviewCount: 52,
    chicory: '0%',
    notes: 'Wild Honey, Brown Sugar, Toasted Hazelnut',
    isArtisanal: true,
    description:
        'Specialty yellow-honey processed Robusta beans naturally sun-dried with mucilage intact for enhanced natural sweetness.',
    imageUrl:
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&q=80',
    sizes: ['250g', '500g'],
    grinds: ['Whole Bean', 'Filter Grind'],
  ),
  Product(
    id: '15',
    name: 'Navira Coorg Cold Brew Blend (70:30)',
    origin: 'Coorg High-Range',
    roastLevel: 'Medium-Dark',
    price: 440,
    originalPrice: 560,
    rating: 4.8,
    reviewCount: 79,
    chicory: '0%',
    notes: 'Smooth Vanilla, Sweet Cocoa, Zero Bitterness',
    isArtisanal: true,
    description:
        'Specifically coarse-ground 70% Robusta & 30% Arabica blend curated for 16-24 hour immersion cold brewing.',
    imageUrl:
        'https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Extra Coarse Grind', 'Whole Bean'],
  ),
  Product(
    id: '16',
    name: 'Navira Cinnamon Spiced Coorg Filter Coffee',
    origin: 'Coorg Spices',
    roastLevel: 'Dark Roast',
    price: 475,
    originalPrice: 590,
    rating: 4.6,
    reviewCount: 63,
    chicory: '15%',
    notes: 'Ceylon Cinnamon, Sweet Wood, Warm Decoction',
    isArtisanal: true,
    description:
        'Dark roasted Coorg coffee powder blended with authentic Ceylon cinnamon stick powder for a aromatic spice twist.',
    imageUrl:
        'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=600&q=80',
    sizes: ['250g', '500g'],
    grinds: ['Fine Filter Grind'],
  ),
  Product(
    id: '17',
    name: 'Navira Hazelnut Cream Instant Coffee',
    origin: 'Coorg Craft Series',
    roastLevel: 'Medium Roast',
    price: 295,
    originalPrice: 390,
    rating: 4.9,
    reviewCount: 144,
    chicory: '0%',
    notes: 'Creamy Nut, Praline, Sweet Finish',
    isArtisanal: true,
    description:
        '100% pure freeze-dried Robusta instant coffee infused with roasted hazelnut cream flavor. Dissolves instantly in milk or water.',
    imageUrl:
        'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=600&q=80',
    sizes: ['60g Jar', '120g Pack'],
    grinds: ['Instant Granules'],
  ),
  Product(
    id: '18',
    name: 'Navira French Vanilla Instant Coffee',
    origin: 'Coorg Craft Series',
    roastLevel: 'Medium Roast',
    price: 295,
    originalPrice: 390,
    rating: 4.8,
    reviewCount: 128,
    chicory: '0%',
    notes: 'Madagascar Vanilla Pod, Velvet',
    isArtisanal: true,
    description:
        'Aromatic instant coffee with natural extract of Madagascar vanilla beans. Rich, sweet aroma with zero added sugar.',
    imageUrl:
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&q=80',
    sizes: ['60g Jar', '120g Pack'],
    grinds: ['Instant Granules'],
  ),
  Product(
    id: '19',
    name: 'Navira Raw Green Robusta Detox Beans',
    origin: 'Virajpet, Coorg',
    roastLevel: 'Unroasted Raw',
    price: 330,
    originalPrice: 420,
    rating: 4.5,
    reviewCount: 48,
    chicory: '0%',
    notes: 'Raw Grain, Green Tea Flavor',
    isArtisanal: true,
    description:
        'High-elevation unroasted green Robusta beans containing active CGA antioxidants. Perfect for brewing light green coffee tea.',
    imageUrl:
        'https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Whole Beans', 'Crushed Powder'],
  ),
  Product(
    id: '20',
    name: 'Navira Heritage Coorg Filter Coffee (85:15)',
    origin: 'Coorg Traditional',
    roastLevel: 'Deep Dark Roast',
    price: 340,
    originalPrice: 450,
    rating: 4.9,
    reviewCount: 186,
    chicory: '15%',
    notes: 'Heavy Decoction, Chocolate Mousse',
    isArtisanal: true,
    description:
        'Heritage blend featuring 85% high-body Coorg Robusta & Arabica with 15% dark roasted chicory for a golden, thick decoction.',
    imageUrl:
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&q=80',
    sizes: ['250g', '500g', '1kg'],
    grinds: ['Fine Filter Grind'],
  ),
];
