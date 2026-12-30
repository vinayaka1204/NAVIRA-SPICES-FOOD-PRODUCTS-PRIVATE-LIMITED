// Verified company configuration & streamlined 5-product corporate catalog
// NAVIRA SPICES & FOOD PRODUCTS PRIVATE LIMITED

const NAVIRA_CONFIG = {
  legalName: 'NAVIRA SPICES & FOOD PRODUCTS PRIVATE LIMITED',
  brandName: 'Navira Spices & Food Products',
  whatsappNumber: '917975725515',
  whatsappDisplay: '+91 7975725515',
  email: 'vinyakakv586@gmail.com',
  address: 'Shanivarsanthe, Somvarpet (TQ), Kodagu (District), Karnataka - 571235',
  mapsUrl: 'https://www.google.com/maps/search/?api=1&query=' + encodeURIComponent('Shanivarsanthe, Somvarpet, Kodagu, Karnataka 571235'),
  mapsEmbedUrl: 'https://www.google.com/maps?q=Shanivarsanthe,+Somvarpet,+Kodagu,+Karnataka+571235&output=embed'
};

const NAVIRA_CATEGORIES = [
  'All Products',
  'Whole Spices',
  'Natural Honey',
  'Coffee Beans'
];

// EXACTLY FIVE MAIN PRODUCTS
const NAVIRA_PRODUCTS = [
  {
    id: 'cardamom',
    name: 'Cardamom',
    category: 'Whole Spices',
    origin: 'Coorg (Kodagu), Karnataka',
    badgeLabel: '2 Varieties',
    variantLabel: 'Select Variety',
    description: 'Premium whole cardamom sourced from shade-grown spice estates in Kodagu, Western Ghats. Available in Green Cardamom and White Cardamom varieties.',
    imageUrl: 'images/cardamom.jpg',
    varieties: [
      {
        id: 'green-cardamom',
        name: 'Green Cardamom',
        shortLabel: 'Green Cardamom',
        imageUrl: 'images/cardamom.jpg',
        description: 'Vibrant whole Green Cardamom pods harvested from shade-grown Kodagu estates. Hand-sorted for vivid color, fresh natural aroma, and retail or bulk supply.',
        notes: 'Sweet Floral, Fresh Citrus, Aromatic',
        form: 'Whole Green Pods'
      },
      {
        id: 'white-cardamom',
        name: 'White Cardamom',
        shortLabel: 'White Cardamom',
        imageUrl: 'images/white_cardamom_bowl.jpg',
        description: 'Select creamy White Cardamom pods with a mild, refined aroma suited for culinary use, desserts, bakery products, retail jars, and bulk supply.',
        notes: 'Delicate Floral, Subtle Warmth, Smooth',
        form: 'Whole White Pods'
      }
    ],
    sizes: ['[Editable: 100g / 250g / 500g / 1kg / Bulk]'],
    packaging: 'Sealed aroma-lock pouches & bulk sacks (custom packaging on inquiry).',
    specs: {
      Origin: 'Coorg (Kodagu), Western Ghats',
      Category: 'Whole Spices',
      Varieties: 'Green Cardamom, White Cardamom',
      Pricing: 'Price on Inquiry'
    }
  },
  {
    id: 'black-pepper',
    name: 'Black Pepper',
    category: 'Whole Spices',
    origin: 'Coorg (Kodagu), Karnataka',
    badgeLabel: '2 Grades',
    variantLabel: 'Select Grade',
    description: 'Sun-dried whole Black Pepper cultivated beneath native forest canopy in Kodagu. Available in Bold Large Size and Standard Small Size grades.',
    imageUrl: 'images/black_pepper.jpg',
    varieties: [
      {
        id: 'bold-black-pepper',
        name: 'Bold Black Pepper – Large Size',
        shortLabel: 'Bold – Large Size',
        imageUrl: 'images/black_pepper.jpg',
        description: 'Large, full-bodied bold black peppercorns sorted for uniform size, rich aroma, and warm pungency—ideal for retail packs, gourmet cooking, and bulk supply.',
        notes: 'Bold Pungency, Woody, Rich Aroma',
        form: 'Large Whole Peppercorns'
      },
      {
        id: 'standard-black-pepper',
        name: 'Standard Black Pepper – Small Size',
        shortLabel: 'Standard – Small Size',
        imageUrl: 'images/black_pepper_small.jpg',
        description: 'Compact, fine standard-size black peppercorns offering crisp spice warmth—well suited for everyday culinary use, grinding, food processing, and wholesale orders.',
        notes: 'Crisp Spice, Warm Heat, Classic',
        form: 'Small Whole Peppercorns'
      }
    ],
    sizes: ['[Editable: 100g / 250g / 500g / 1kg / Bulk]'],
    packaging: 'Sealed aroma-lock pouches & bulk sacks (custom packaging on inquiry).',
    specs: {
      Origin: 'Coorg (Kodagu), Western Ghats',
      Category: 'Whole Spices',
      Grades: 'Bold (Large Size), Standard (Small Size)',
      Pricing: 'Price on Inquiry'
    }
  },
  {
    id: 'natural-honey',
    name: 'Natural Honey',
    category: 'Natural Honey',
    origin: 'Coorg Forests, Karnataka',
    badgeLabel: 'Natural Honey',
    variantLabel: 'Select View / Option',
    description: 'Golden Natural Honey sourced from the flowering forests of the Western Ghats. Available in hygienic glass jars and bulk options upon inquiry.',
    imageUrl: 'images/honey_dipper.jpg',
    varieties: [
      {
        id: 'golden-natural-honey',
        name: 'Natural Honey (Glass Jar)',
        shortLabel: 'Golden Honey',
        imageUrl: 'images/honey_dipper.jpg',
        description: 'Rich amber golden Natural Honey filled cleanly for retail shelves, homes, hospitality, and wholesale buyers.',
        notes: 'Floral Sweetness, Rich Amber, Smooth',
        form: 'Liquid Natural Honey'
      },
      {
        id: 'honeycomb-natural-honey',
        name: 'Natural Honey (Honeycomb Reference)',
        shortLabel: 'Honeycomb View',
        imageUrl: 'images/honeycomb.jpg',
        description: 'Close-up natural honeycomb presentation highlighting authentic golden wax cells and translucent amber honey. Contact us for current harvest availability.',
        notes: 'Natural Wax & Amber Nectar',
        form: 'Check Availability on Inquiry'
      }
    ],
    sizes: ['[Editable: 250g / 500g / 1kg Jar / Bulk]'],
    packaging: 'Transparent glass jars & bulk food-grade containers on inquiry.',
    specs: {
      Origin: 'Western Ghats / Coorg Region',
      Category: 'Natural Honey',
      Packaging: 'Glass Jars & Bulk Options',
      Pricing: 'Price on Inquiry'
    }
  },
  {
    id: 'coorg-arabica-beans',
    name: 'Coorg Arabica Coffee Beans',
    category: 'Coffee Beans',
    origin: 'Coorg Estates, Karnataka',
    badgeLabel: 'Whole Beans',
    variantLabel: 'Verified Bean Info',
    description: 'Premium whole Coorg Arabica Coffee Beans sourced from shade-grown high-altitude estates in Coorg. Supplied strictly as whole coffee beans.',
    imageUrl: 'images/arabica_beans.jpg',
    varieties: [
      {
        id: 'arabica-whole-beans',
        name: 'Coorg Arabica Coffee Beans',
        shortLabel: 'Whole Arabica Beans',
        imageUrl: 'images/arabica_beans.jpg',
        description: 'Single-origin Coorg Arabica Coffee Beans (peaberry / estate-grown) with classic oval form and S-shaped crease. Verified existing notes: Cocoa, Nutty, Berry.',
        notes: 'Cocoa, Nutty, Berry',
        form: 'Whole Coffee Beans Only'
      }
    ],
    sizes: ['250g', '500g', '1kg', 'Bulk (On Inquiry)'],
    packaging: 'Kraft / sealed barrier bags (bulk & export sacks on inquiry).',
    specs: {
      Origin: 'Coorg Estates (Kodagu)',
      Category: 'Coffee Beans',
      Form: 'Whole Arabica Beans',
      Pricing: 'Price on Inquiry'
    }
  },
  {
    id: 'coorg-robusta-beans',
    name: 'Coorg Robusta Coffee Beans',
    category: 'Coffee Beans',
    origin: 'Coorg Valley, Karnataka',
    badgeLabel: 'Whole Beans',
    variantLabel: 'Verified Bean Info',
    description: 'Bold whole Coorg Robusta Coffee Beans cultivated under native tree canopy in Coorg Valley. Supplied strictly as whole coffee beans.',
    imageUrl: 'images/robusta_beans.jpg',
    varieties: [
      {
        id: 'robusta-whole-beans',
        name: 'Coorg Robusta Coffee Beans',
        shortLabel: 'Whole Robusta Beans',
        imageUrl: 'images/robusta_beans.jpg',
        description: 'High-body Coorg Robusta Coffee Beans (including Somwarpet & Suntikoppa estate lots) with characteristic round bean shape and straight crease. Verified existing notes: Smoky, Dark Chocolate, Intense.',
        notes: 'Smoky, Dark Chocolate, Intense',
        form: 'Whole Coffee Beans Only'
      }
    ],
    sizes: ['250g', '500g', '1kg', 'Bulk (On Inquiry)'],
    packaging: 'Kraft / sealed barrier bags (bulk & export sacks on inquiry).',
    specs: {
      Origin: 'Coorg Valley (Kodagu)',
      Category: 'Coffee Beans',
      Form: 'Whole Robusta Beans',
      Pricing: 'Price on Inquiry'
    }
  }
];

const NAVIRA_ORIGINS = [
  { name: 'Coorg', note: 'Primary HQ Region', query: 'Coorg Spice Plantations, Kodagu, Karnataka' },
  { name: 'Chikmagalur', note: 'Western Ghats Belt', query: 'Chikmagalur Estates, Karnataka' },
  { name: 'Nilgiris', note: '5,000+ ft Hills', query: 'Nilgiris Spice Region, Tamil Nadu' },
  { name: 'Malabar Coast', note: 'Heritage Spice Belt', query: 'Malabar Coast Spice Region, Kerala' },
  { name: 'Wayanad', note: 'Pepper & Cardamom', query: 'Wayanad Spice Plantations, Kerala' }
];

const NAVIRA_GALLERY = [
  { src: 'images/cardamom.jpg', title: 'Green Cardamom', category: 'Cardamom' },
  { src: 'images/white_cardamom_bowl.jpg', title: 'White Cardamom', category: 'Cardamom' },
  { src: 'images/white_cardamom_macro.jpg', title: 'White Cardamom Close-Up', category: 'Cardamom' },
  { src: 'images/white_cardamom_pack.jpg', title: 'Cardamom Export Packaging', category: 'Packaging' },
  { src: 'images/black_pepper.jpg', title: 'Bold Black Pepper – Large Size', category: 'Black Pepper' },
  { src: 'images/black_pepper_small.jpg', title: 'Standard Black Pepper – Small Size', category: 'Black Pepper' },
  { src: 'images/honey_dipper.jpg', title: 'Natural Honey Dipper Pour', category: 'Natural Honey' },
  { src: 'images/honeycomb.jpg', title: 'Natural Honey Honeycomb', category: 'Natural Honey' },
  { src: 'images/honey_jars.jpg', title: 'Natural Honey Glass Jars', category: 'Packaging' },
  { src: 'images/arabica_beans.jpg', title: 'Coorg Arabica Coffee Beans', category: 'Coffee Beans' },
  { src: 'images/robusta_beans.jpg', title: 'Coorg Robusta Coffee Beans', category: 'Coffee Beans' },
  { src: 'images/cardamom_farm.jpg', title: 'Kodagu Spice Plantation', category: 'Agriculture' }
];
