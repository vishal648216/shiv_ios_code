import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import '../theme/responsive.dart';
import '../widgets/cards.dart';
import '../widgets/common_widgets.dart';
import 'cart_checkout_screens.dart';
import 'category_screen.dart';
import 'kitchen_detail_screen.dart';
import 'location_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _category = 'all';
  final Set<String> _filters = {};
  final PageController _bannerPage = PageController(viewportFraction: 0.88);

  bool _matchFilter(Kitchen k) {
    if (_filters.contains('Pure Veg') && !k.pureVeg) {
      return false;
    }
    if (_filters.contains('Satvik / Jain') && !(k.satvik || k.jain)) {
      return false;
    }
    if (_filters.contains('Under 30 mins') && k.timeMins >= 30) {
      return false;
    }
    if (_filters.contains('4.7+ Rated') && k.rating < 4.7) {
      return false;
    }
    if (_filters.contains('Offers') && k.offer == null) {
      return false;
    }
    return true;
  }

  List<Kitchen> get _visible {
    var list = MockData.kitchens.where(_matchFilter).toList();
    if (_category != 'all') {
      list = list.where((k) => k.categoryId == _category).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _header(context),
          Expanded(
            child: ListView(
              padding: EdgeInsets.only(
                bottom: AppResponsive.bottomNavClearance(context),
              ),
              children: [
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SearchBox(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SearchScreen()),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _offerCarousel(),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SectionHeader(
                    title: 'Explore by Specialty',
                    subtitle: 'Gujarati, Kathiyawadi & Satvik pure veg',
                    actionText: 'See all',
                    onAction: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            CategoryScreen(category: MockData.categories.first),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: AppResponsive.scaledHeight(
                    context,
                    118,
                    compact: 110,
                    large: 130,
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 6),
                    itemBuilder: (_, i) {
                      final c = MockData.categories[i];
                      return CategoryTile(
                        category: c,
                        selected: _category == c.id,
                        onTap: () => setState(() => _category = c.id),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 56,
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final f in const [
                        'Pure Veg',
                        'Satvik / Jain',
                        'Under 30 mins',
                        '4.7+ Rated',
                        'Offers',
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 9),
                          child: GlossyChip(
                            label: f,
                            icon: f == 'Pure Veg'
                                ? Icons.eco_rounded
                                : f == 'Offers'
                                ? Icons.local_offer_rounded
                                : null,
                            selected: _filters.contains(f),
                            onTap: () => setState(() {
                              _filters.contains(f)
                                  ? _filters.remove(f)
                                  : _filters.add(f);
                            }),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SectionHeader(
                    title: 'Kitchens delivering to Kudasan',
                    subtitle:
                        'Showing ${_visible.length} approved kitchens within delivery radius',
                  ),
                ),
                const SizedBox(height: 14),
                if (_visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 30, bottom: 10),
                    child: EmptyState(
                      icon: Icons.search_off_rounded,
                      title: 'No kitchens match these filters',
                      message:
                          'Try removing a filter — more pure veg kitchens are joining Gandhinagar soon.',
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        for (int i = 0; i < _visible.length; i++) ...[
                          if (i > 0) const SizedBox(height: 16),
                          Reveal(
                            index: i,
                            child: KitchenCard(
                              kitchen: _visible[i],
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      KitchenDetailScreen(kitchen: _visible[i]),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 26),
                _trustStrip(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 13),
          child: Column(
            children: [
              Row(
                children: [
                  const OmLogo(size: 42),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ShivOnlineService',
                          style: AppText.h3(size: 15.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'EXPRESS PURE VEG FOOD',
                          style: AppText.muted(
                            size: 9.5,
                          ).copyWith(letterSpacing: 1.2),
                        ),
                      ],
                    ),
                  ),
                  AnimatedBuilder(
                    animation: cartState,
                    builder: (context, _) => GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      ),
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        decoration: BoxDecoration(
                          gradient: AppGradients.primary,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: AppShadows.primary,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                              size: 19,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Cart',
                              style: AppText.body(
                                color: Colors.white,
                                size: 13.5,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                '${cartState.count}',
                                style: AppText.body(
                                  size: 12,
                                  color: AppColors.primary,
                                ).copyWith(fontWeight: FontWeight.w900),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LocationScreen()),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            color: AppColors.primary,
                            size: 17,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Kudasan (382421)',
                            style: AppText.body(
                              size: 13,
                            ).copyWith(fontWeight: FontWeight.w700),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: AppColors.muted,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 16,
                        color: AppColors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Delivering in 25–35 mins',
                        style: AppText.body(
                          size: 12.5,
                          color: AppColors.green,
                        ).copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _offerCarousel() {
    final offers = <(Gradient, String, String, String, String)>[
      (
        AppGradients.primary,
        '50% OFF',
        'On your first Gujarati Thali',
        'WELCOME50',
        Img.banner,
      ),
      (
        AppGradients.green,
        'Free Delivery',
        'On all Satvik & Jain kitchens',
        'SATVIK',
        Img.satvik,
      ),
      (
        AppGradients.deepBrown,
        'Buy 1 Get 1',
        'Kathiyawadi Thali — every day',
        'KATHI1',
        Img.kathiyawadi,
      ),
    ];
    return SizedBox(
      height: 158,
      child: PageView.builder(
        controller: _bannerPage,
        itemCount: offers.length,
        itemBuilder: (_, i) {
          final (grad, title, sub, code, img) = offers[i];
          return Container(
            margin: EdgeInsets.only(left: i == 0 ? 16 : 6, right: 6),
            decoration: BoxDecoration(
              gradient: grad,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -24,
                  top: -24,
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 8, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              title,
                              style: AppText.body(
                                color: Colors.white,
                                size: 22,
                              ).copyWith(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              sub,
                              style: AppText.body(
                                color: Colors.white.withValues(alpha: 0.9),
                                size: 13,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.55),
                                  style: BorderStyle.solid,
                                ),
                              ),
                              child: Text(
                                'Code: $code',
                                style: AppText.body(
                                  color: Colors.white,
                                  size: 11.5,
                                ).copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Container(
                        padding: const EdgeInsets.all(3.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.9),
                          boxShadow: AppShadows.soft,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            img,
                            width: 92,
                            height: 92,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _trustStrip() {
    final items = <(IconData, String, String)>[
      (
        Icons.verified_rounded,
        'FSSAI Registered',
        'Verified pure veg kitchens',
      ),
      (
        Icons.delivery_dining_rounded,
        'Express Delivery',
        'Hot & fresh under 35 mins',
      ),
      (Icons.eco_rounded, 'Satvik & Jain', 'No onion, no garlic options'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppShadows.soft,
                ),
                child: Column(
                  children: [
                    Icon(items[i].$1, color: AppColors.primary, size: 24),
                    const SizedBox(height: 7),
                    Text(
                      items[i].$2,
                      textAlign: TextAlign.center,
                      style: AppText.body(
                        size: 12,
                      ).copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      items[i].$3,
                      textAlign: TextAlign.center,
                      style: AppText.muted(size: 10.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
