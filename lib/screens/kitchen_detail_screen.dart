import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import '../widgets/common_widgets.dart';
import 'cart_checkout_screens.dart';

class KitchenDetailScreen extends StatefulWidget {
  final Kitchen kitchen;
  const KitchenDetailScreen({super.key, required this.kitchen});

  @override
  State<KitchenDetailScreen> createState() => _KitchenDetailScreenState();
}

class _KitchenDetailScreenState extends State<KitchenDetailScreen> {
  String _section = 'All';
  bool _fav = false;

  @override
  Widget build(BuildContext context) {
    final kitchen = widget.kitchen;
    final allDishes = MockData.dishesOf(kitchen.id);
    final sections = <String>{
      'All',
      for (final d in allDishes) d.section,
    }.toList();
    final visible = _section == 'All'
        ? allDishes
        : allDishes.where((d) => d.section == _section).toList();

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 230,
                pinned: true,
                backgroundColor: Colors.transparent,
                systemOverlayStyle: SystemUiOverlayStyle.light,
                leading: const Padding(
                  padding: EdgeInsets.only(left: 14),
                  child: CircleBackButton(),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: Row(
                      children: [
                        _glassIcon(Icons.share_rounded, () {
                          showAppSnack(
                            context,
                            'Kitchen link copied',
                            icon: Icons.link_rounded,
                          );
                        }),
                        const SizedBox(width: 9),
                        _glassIcon(
                          _fav
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          () => setState(() => _fav = !_fav),
                          active: _fav,
                        ),
                      ],
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(kitchen.image, fit: BoxFit.cover),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: AppGradients.bottomFade,
                        ),
                      ),
                      Positioned(
                        top: 64,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const VegMark(size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, 12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(18, 24, 18, 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(color: AppColors.border),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(kitchen.name, style: AppText.h1()),
                              ),
                              RatingPill(kitchen.rating, fontSize: 14),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${kitchen.ratingCount} ratings',
                            style: AppText.muted(size: 12.5),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${kitchen.cuisines} • ${kitchen.area}',
                            style: AppText.body(size: 13.5),
                          ),
                          const SizedBox(height: 13),
                          Row(
                            children: [
                              _info(
                                Icons.schedule_rounded,
                                '${kitchen.timeMins} mins',
                              ),
                              const SizedBox(width: 18),
                              _info(
                                Icons.location_on_rounded,
                                '${kitchen.distanceKm} km away',
                              ),
                              const SizedBox(width: 18),
                              _info(
                                Icons.currency_rupee_rounded,
                                '${kitchen.priceForOne} for one',
                              ),
                            ],
                          ),
                          const SizedBox(height: 13),
                          Wrap(
                            spacing: 8,
                            children: [
                              _tag('100% Pure Veg', AppColors.green),
                              if (kitchen.satvik)
                                _tag('Satvik', AppColors.green),
                              if (kitchen.jain)
                                _tag('Jain Options', AppColors.primary),
                              if (kitchen.offer != null)
                                _tag(kitchen.offer!, AppColors.primary),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                  child: SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: sections.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => GlossyChip(
                        label: sections[i],
                        selected: _section == sections[i],
                        onTap: () => setState(() => _section = sections[i]),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 120),
                sliver: SliverList.separated(
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (_, i) => Reveal(
                    index: i,
                    child: DishRow(
                      dish: visible[i],
                      onTap: () => showDishSheet(context, visible[i]),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // floating cart bar when this kitchen has items
          Positioned(
            left: 16,
            right: 16,
            bottom: 18,
            child: AnimatedBuilder(
              animation: cartState,
              builder: (context, _) {
                if (cartState.isEmpty) return const SizedBox.shrink();
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  ),
                  child: Container(
                    height: 58,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      gradient: AppGradients.green,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.green.withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${cartState.count} item${cartState.count > 1 ? 's' : ''} added',
                          style: AppText.body(
                            color: Colors.white,
                            size: 15,
                          ).copyWith(fontWeight: FontWeight.w800),
                        ),
                        const Spacer(),
                        Text(
                          'View Cart • ₹${cartState.subtotal}',
                          style: AppText.body(
                            color: Colors.white,
                            size: 15,
                          ).copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassIcon(IconData icon, VoidCallback onTap, {bool active = false}) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            size: 20,
            color: active ? AppColors.error : AppColors.ink,
          ),
        ),
      ),
    );
  }

  Widget _info(IconData icon, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 17, color: AppColors.primary),
      const SizedBox(width: 4),
      Text(
        text,
        style: AppText.body(size: 12.5).copyWith(fontWeight: FontWeight.w600),
      ),
    ],
  );

  Widget _tag(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AppRadius.pill),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Text(
      label,
      style: AppText.body(
        size: 11.5,
        color: color,
      ).copyWith(fontWeight: FontWeight.w800),
    ),
  );
}
