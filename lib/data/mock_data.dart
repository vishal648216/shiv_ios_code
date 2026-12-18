/// Mock data for the UI phase.
/// Later this file will be replaced by real API responses — screens only
/// depend on these model classes, so nothing else needs to change.
class Img {
  static const banner = 'assets/images/food_banner.jpg';
  static const kathiyawadi = 'assets/images/kathiyawadi_thali.jpg';
  static const satvik = 'assets/images/satvik_prasadam.jpg';
  static const pavBhaji = 'assets/images/pav_bhaji.jpg';
  static const sweets = 'assets/images/desi_ghee_sweets.jpg';
  static const farsan = 'assets/images/farsan_khaman.jpg';
  static const chaas = 'assets/images/chaas_lassi.jpg';
}

class Category {
  final String id, name, sub, image;
  const Category(this.id, this.name, this.sub, this.image);
}

class Kitchen {
  final String id, name, image, cuisines, area, categoryId;
  final double rating, distanceKm;
  final int ratingCount, timeMins, priceForOne;
  final String? offer;
  final bool satvik, jain, under30, pureVeg;
  const Kitchen({
    required this.id,
    required this.name,
    required this.image,
    required this.cuisines,
    required this.area,
    required this.categoryId,
    required this.rating,
    required this.ratingCount,
    required this.timeMins,
    required this.distanceKm,
    required this.priceForOne,
    this.offer,
    this.satvik = false,
    this.jain = false,
    this.under30 = true,
    this.pureVeg = true,
  });
}

class Dish {
  final String id, kitchenId, name, desc, image, section;
  final int price;
  final int? mrp;
  final double rating;
  final bool bestseller, satvik, jain;
  const Dish({
    required this.id,
    required this.kitchenId,
    required this.name,
    required this.desc,
    required this.image,
    required this.section,
    required this.price,
    this.mrp,
    this.rating = 4.5,
    this.bestseller = false,
    this.satvik = false,
    this.jain = false,
  });
  int get discount => mrp == null || mrp! <= price ? 0 : mrp! - price;
}

class PastOrder {
  final String id, kitchenId, kitchenName, image, date, itemsText;
  final int total, count;
  const PastOrder(
    this.id,
    this.kitchenId,
    this.kitchenName,
    this.image,
    this.date,
    this.itemsText,
    this.total,
    this.count,
  );
}

class AppNotification {
  final String title, body, time;
  final int kind; // 0 offer, 1 order, 2 info
  const AppNotification(this.title, this.body, this.time, this.kind);
}

class MockData {
  static const categories = <Category>[
    Category('all', 'All Kitchens', 'All Pure Veg Kitchens', Img.banner),
    Category('thali', 'Gujarati Thali', 'Traditional Full Thalis', Img.banner),
    Category(
      'kathiyawadi',
      'Kathiyawadi',
      'Rustic Saurashtra Taste',
      Img.kathiyawadi,
    ),
    Category('satvik', 'Satvik & Jain', 'No Onion No Garlic', Img.satvik),
    Category('pavbhaji', 'Pav Bhaji', 'Amul Butter Street Food', Img.pavBhaji),
    Category('mithai', 'Desi Ghee Mithai', 'Gir Cow Ghee Sweets', Img.sweets),
    Category('farsan', 'Live Farsan', 'Fresh Khaman & Khandvi', Img.farsan),
    Category('chaas', 'Chaas & Lassi', 'Chilled Dairy Drinks', Img.chaas),
  ];

  static const kitchens = <Kitchen>[
    Kitchen(
      id: 'k1',
      name: 'Shreeji Gujarati Thali',
      image: Img.banner,
      cuisines: 'Gujarati, Thali, Satvik',
      area: 'Kudasan',
      categoryId: 'thali',
      rating: 4.8,
      ratingCount: 2314,
      timeMins: 28,
      distanceKm: 1.2,
      priceForOne: 320,
      offer: '50% OFF up to ₹120',
      satvik: true,
      jain: true,
    ),
    Kitchen(
      id: 'k2',
      name: 'Kathiyawadi Rasoi',
      image: Img.kathiyawadi,
      cuisines: 'Kathiyawadi, Bajri Rotla, Lasaniya',
      area: 'Infocity',
      categoryId: 'kathiyawadi',
      rating: 4.7,
      ratingCount: 1876,
      timeMins: 35,
      distanceKm: 2.4,
      priceForOne: 380,
      offer: 'Buy 1 Get 1 Free',
    ),
    Kitchen(
      id: 'k3',
      name: 'Satvik Bhojnalay',
      image: Img.satvik,
      cuisines: 'Satvik, Jain, Mandir Prasadam',
      area: 'Sector 21',
      categoryId: 'satvik',
      rating: 4.9,
      ratingCount: 964,
      timeMins: 24,
      distanceKm: 0.8,
      priceForOne: 260,
      satvik: true,
      jain: true,
      offer: 'Free Delivery',
    ),
    Kitchen(
      id: 'k4',
      name: 'Shiv Pav Bhaji Center',
      image: Img.pavBhaji,
      cuisines: 'Pav Bhaji, Street Food, Amul Butter',
      area: 'Kudasan',
      categoryId: 'pavbhaji',
      rating: 4.6,
      ratingCount: 3421,
      timeMins: 20,
      distanceKm: 0.6,
      priceForOne: 180,
      offer: 'Flat ₹60 OFF',
    ),
    Kitchen(
      id: 'k5',
      name: 'Gir Ghee Mithai House',
      image: Img.sweets,
      cuisines: 'Desi Ghee Sweets, Mithai, Farsan',
      area: 'Urjanagar',
      categoryId: 'mithai',
      rating: 4.8,
      ratingCount: 1205,
      timeMins: 30,
      distanceKm: 1.8,
      priceForOne: 450,
      satvik: true,
    ),
    Kitchen(
      id: 'k6',
      name: 'Fresh Farsan Live',
      image: Img.farsan,
      cuisines: 'Khaman, Khandvi, Dhokla Farsan',
      area: 'Infocity Tower 2',
      categoryId: 'farsan',
      rating: 4.5,
      ratingCount: 874,
      timeMins: 18,
      distanceKm: 1.5,
      priceForOne: 150,
      jain: true,
      offer: '20% OFF up to ₹50',
    ),
    Kitchen(
      id: 'k7',
      name: 'Chaas & Lassi Point',
      image: Img.chaas,
      cuisines: 'Chaas, Lassi, Cold Drinks',
      area: 'Kudasan',
      categoryId: 'chaas',
      rating: 4.4,
      ratingCount: 642,
      timeMins: 15,
      distanceKm: 0.9,
      priceForOne: 110,
      under30: true,
    ),
    Kitchen(
      id: 'k8',
      name: 'Mandir Prasadam Kitchen',
      image: Img.satvik,
      cuisines: 'Satvik Prasadam, Khichdi Prasad',
      area: 'Sector 21',
      categoryId: 'satvik',
      rating: 4.9,
      ratingCount: 517,
      timeMins: 40,
      distanceKm: 3.1,
      priceForOne: 210,
      satvik: true,
      jain: true,
      under30: false,
    ),
  ];

  static Kitchen kitchenById(String id) =>
      kitchens.firstWhere((k) => k.id == id, orElse: () => kitchens.first);

  static const dishes = <Dish>[
    // k1 Shreeji Gujarati Thali
    Dish(
      id: 'd1',
      kitchenId: 'k1',
      name: 'Premium Gujarati Thali',
      desc:
          'Dal, kadhi, 3 sabji, roti, bhakri, rice, salad, papad, sweet & chaas. Complete homestyle thali.',
      image: Img.banner,
      section: 'Thalis',
      price: 299,
      mrp: 380,
      rating: 4.8,
      bestseller: true,
      satvik: true,
    ),
    Dish(
      id: 'd2',
      kitchenId: 'k1',
      name: 'Mini Gujarati Thali',
      desc: 'Dal, sabji, roti, rice, salad & papad — perfect light meal.',
      image: Img.banner,
      section: 'Thalis',
      price: 199,
      rating: 4.6,
    ),
    Dish(
      id: 'd3',
      kitchenId: 'k1',
      name: 'Jain Satvik Thali',
      desc: 'No onion, no garlic Jain thali with Jain dal, sabji & roti.',
      image: Img.satvik,
      section: 'Thalis',
      price: 279,
      mrp: 320,
      rating: 4.9,
      satvik: true,
      jain: true,
    ),
    Dish(
      id: 'd4',
      kitchenId: 'k1',
      name: 'Farsan Combo (Khaman + Handvo)',
      desc: 'Soft nylon khaman with tangy handvo slice & chutney.',
      image: Img.farsan,
      section: 'Farsan',
      price: 149,
      rating: 4.5,
    ),
    // k2 Kathiyawadi
    Dish(
      id: 'd5',
      kitchenId: 'k2',
      name: 'Kathiyawadi Thali',
      desc: 'Lasanyia bataka, sev tameta, bajri rotla, khichdi, ghee & gur.',
      image: Img.kathiyawadi,
      section: 'Thalis',
      price: 349,
      mrp: 420,
      rating: 4.7,
      bestseller: true,
    ),
    Dish(
      id: 'd6',
      kitchenId: 'k2',
      name: 'Bajri Rotla + Ghee (2 pc)',
      desc: 'Rustic bajri rotla served hot with desi ghee & gud.',
      image: Img.kathiyawadi,
      section: 'Rotla Combos',
      price: 129,
      rating: 4.6,
    ),
    Dish(
      id: 'd7',
      kitchenId: 'k2',
      name: 'Sev Masala Sabji',
      desc: 'Spicy Kathiyawadi sev masala with garlic tadka & coriander.',
      image: Img.kathiyawadi,
      section: 'Sabji',
      price: 189,
      rating: 4.5,
    ),
    // k3 Satvik
    Dish(
      id: 'd8',
      kitchenId: 'k3',
      name: 'Satvik Bhojan Thali',
      desc: 'No onion-garlic satvik meal: dal, 2 sabji, roti, rice, kheer.',
      image: Img.satvik,
      section: 'Satvik Thalis',
      price: 249,
      mrp: 299,
      rating: 4.9,
      bestseller: true,
      satvik: true,
      jain: true,
    ),
    Dish(
      id: 'd9',
      kitchenId: 'k3',
      name: 'Mandir Khichdi Prasadam',
      desc: 'Comforting moong dal khichdi prasad with papad & pickle.',
      image: Img.satvik,
      section: 'Prasadam',
      price: 149,
      rating: 4.8,
      satvik: true,
      jain: true,
    ),
    Dish(
      id: 'd10',
      kitchenId: 'k3',
      name: 'Jain Jain Pulao',
      desc: 'Fragrant Jain pulao loaded with veggies & dry fruits.',
      image: Img.satvik,
      section: 'Satvik Thalis',
      price: 199,
      rating: 4.6,
      satvik: true,
      jain: true,
    ),
    // k4 Pav Bhaji
    Dish(
      id: 'd11',
      kitchenId: 'k4',
      name: 'Amul Butter Pav Bhaji',
      desc:
          'Mumbai-style bhaji smashed with Amul butter, 2 butter pav & salad.',
      image: Img.pavBhaji,
      section: 'Pav Bhaji',
      price: 179,
      mrp: 220,
      rating: 4.6,
      bestseller: true,
    ),
    Dish(
      id: 'd12',
      kitchenId: 'k4',
      name: 'Paneer Pav Bhaji',
      desc: 'Loaded paneer bhaji with extra butter & masala pav.',
      image: Img.pavBhaji,
      section: 'Pav Bhaji',
      price: 219,
      rating: 4.5,
    ),
    Dish(
      id: 'd13',
      kitchenId: 'k4',
      name: 'Masala Pav (4 pc)',
      desc: 'Tawa masala pav finger-licking street style.',
      image: Img.pavBhaji,
      section: 'Extras',
      price: 99,
      rating: 4.4,
    ),
    // k5 Mithai
    Dish(
      id: 'd14',
      kitchenId: 'k5',
      name: 'Gir Cow Ghee Mysore Pak (500g)',
      desc: 'Melt-in-mouth mysore pak made in pure Gir cow ghee.',
      image: Img.sweets,
      section: 'Sweets',
      price: 399,
      mrp: 450,
      rating: 4.8,
      bestseller: true,
      satvik: true,
    ),
    Dish(
      id: 'd15',
      kitchenId: 'k5',
      name: 'Kesar Kaju Katli (500g)',
      desc: 'Rich kaju katli topped with kesar & edible silver varq.',
      image: Img.sweets,
      section: 'Sweets',
      price: 549,
      rating: 4.9,
      satvik: true,
    ),
    Dish(
      id: 'd16',
      kitchenId: 'k5',
      name: 'Ghee Jalebi (250g)',
      desc: 'Crispy hot jalebi soaked in light sugar syrup.',
      image: Img.sweets,
      section: 'Sweets',
      price: 159,
      rating: 4.7,
    ),
    // k6 Farsan
    Dish(
      id: 'd17',
      kitchenId: 'k6',
      name: 'Nylon Khaman (500g)',
      desc: 'Super soft nylon khaman with rai tadka & coconut.',
      image: Img.farsan,
      section: 'Live Farsan',
      price: 129,
      rating: 4.5,
      bestseller: true,
      jain: true,
    ),
    Dish(
      id: 'd18',
      kitchenId: 'k6',
      name: 'Khandvi Roll (8 pc)',
      desc: 'Smooth Gujarati khandvi rolls with tempered mustard seeds.',
      image: Img.farsan,
      section: 'Live Farsan',
      price: 149,
      rating: 4.6,
      jain: true,
    ),
    Dish(
      id: 'd19',
      kitchenId: 'k6',
      name: 'Handvo Slice',
      desc: 'Crispy rice-dal handvo with bottle gourd & sesame top.',
      image: Img.farsan,
      section: 'Live Farsan',
      price: 119,
      rating: 4.4,
    ),
    // k7 Chaas
    Dish(
      id: 'd20',
      kitchenId: 'k7',
      name: 'Masala Chaas (300ml)',
      desc: 'Chilled spiced buttermilk with roasted jeera & mint.',
      image: Img.chaas,
      section: 'Chaas',
      price: 49,
      rating: 4.4,
    ),
    Dish(
      id: 'd21',
      kitchenId: 'k7',
      name: 'Sweet Punjabi Lassi',
      desc: 'Thick creamy lassi topped with malai & pista.',
      image: Img.chaas,
      section: 'Lassi',
      price: 89,
      mrp: 110,
      rating: 4.6,
      bestseller: true,
    ),
    Dish(
      id: 'd22',
      kitchenId: 'k7',
      name: 'Mango Lassi (300ml)',
      desc: 'Seasonal alphonso mango lassi, naturally sweet.',
      image: Img.chaas,
      section: 'Lassi',
      price: 99,
      rating: 4.5,
    ),
    // k8 Prasadam
    Dish(
      id: 'd23',
      kitchenId: 'k8',
      name: 'Temple Prasad Thali',
      desc: 'Simple satvik prasad thali served with blessings.',
      image: Img.satvik,
      section: 'Prasadam',
      price: 199,
      rating: 4.9,
      satvik: true,
      jain: true,
      bestseller: true,
    ),
    Dish(
      id: 'd24',
      kitchenId: 'k8',
      name: 'Panchamrut & Khichdi Combo',
      desc: 'Panchamrut bowl with hot khichdi prasad.',
      image: Img.satvik,
      section: 'Prasadam',
      price: 169,
      rating: 4.8,
      satvik: true,
      jain: true,
    ),
  ];

  static Dish dishById(String id) =>
      dishes.firstWhere((d) => d.id == id, orElse: () => dishes.first);

  static List<Dish> dishesOf(String kitchenId) =>
      dishes.where((d) => d.kitchenId == kitchenId).toList();

  static const pastOrders = <PastOrder>[
    PastOrder(
      'ORD7821',
      'k1',
      'Shreeji Gujarati Thali',
      Img.banner,
      'Today, 1:05 PM',
      '1 × Premium Gujarati Thali, 1 × Mini Thali',
      598,
      2,
    ),
    PastOrder(
      'ORD7710',
      'k4',
      'Shiv Pav Bhaji Center',
      Img.pavBhaji,
      'Yesterday, 8:40 PM',
      '2 × Amul Butter Pav Bhaji',
      358,
      2,
    ),
    PastOrder(
      'ORD7602',
      'k5',
      'Gir Ghee Mithai House',
      Img.sweets,
      '12 Dec, 11:20 AM',
      '1 × Mysore Pak 500g',
      399,
      1,
    ),
  ];

  static const notifications = <AppNotification>[
    AppNotification(
      '50% OFF on your first thali',
      'Use code WELCOME50 on Shreeji Gujarati Thali. Today only!',
      '12m ago',
      0,
    ),
    AppNotification(
      'Order delivered',
      'Your Pav Bhaji order was delivered. Rate your meal!',
      '1h ago',
      1,
    ),
    AppNotification(
      'Live Farsan is now open',
      'Fresh khaman made to order near Infocity. Under 30 mins.',
      '3h ago',
      2,
    ),
    AppNotification(
      'Free delivery weekend',
      'Free delivery on all Satvik & Jain kitchens this Sunday.',
      'Yesterday',
      0,
    ),
  ];

  static const trendingSearches = <String>[
    'Gujarati Thali',
    'Pav Bhaji',
    'Khaman',
    'Jain Thali',
    'Mysore Pak',
    'Chaas',
    'Khandvi',
  ];
}
