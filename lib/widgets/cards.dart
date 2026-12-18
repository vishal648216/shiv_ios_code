import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

/// Circular specialty tile (Home screen).
class CategoryTile extends StatelessWidget {
  final Category category;
  final bool selected;
  final VoidCallback? onTap;
  const CategoryTile({
    super.key,
    required this.category,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: selected ? AppGradients.primary : null,
                border: Border.all(
                  color: selected ? Colors.transparent : AppColors.border,
                  width: 1.4,
                ),
                boxShadow: selected ? AppShadows.primary : AppShadows.soft,
              ),
              child: ClipOval(
                child: Stack(
                  children: [
                    Image.asset(
                      category.image,
                      width: 62,
                      height: 62,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 6,
                      left: 12,
                      child: Container(
                        width: 22,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: AppText.body(
                size: 12,
              ).copyWith(fontWeight: FontWeight.w700, height: 1.15),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kitchen listing card used on Home / Category screens.
class KitchenCard extends StatelessWidget {
  final Kitchen kitchen;
  final VoidCallback? onTap;
  const KitchenCard({super.key, required this.kitchen, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            boxShadow: AppShadows.card,
            border: Border.all(color: AppColors.border.withValues(alpha: 0.7)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppRadius.xl),
                    ),
                    child: Image.asset(
                      kitchen.image,
                      height: 168,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 168,
                    decoration: const BoxDecoration(
                      gradient: AppGradients.bottomFade,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(AppRadius.xl),
                      ),
                    ),
                  ),
                  if (kitchen.offer != null)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppGradients.green,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.green.withValues(alpha: 0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          kitchen.offer!,
                          style: AppText.body(
                            color: Colors.white,
                            size: 11.5,
                          ).copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(9),
                        boxShadow: AppShadows.soft,
                      ),
                      child: const VegMark(size: 17),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Row(
                      children: [
                        RatingPill(kitchen.rating),
                        const SizedBox(width: 7),
                        Text(
                          '${kitchen.ratingCount}+ ratings',
                          style: AppText.body(
                            color: Colors.white,
                            size: 12,
                          ).copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 13, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            kitchen.name,
                            style: AppText.h3(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (kitchen.satvik) _miniTag('Satvik', AppColors.green),
                        if (kitchen.jain) ...[
                          const SizedBox(width: 5),
                          _miniTag('Jain', AppColors.primary),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${kitchen.cuisines} • ${kitchen.area}',
                      style: AppText.muted(size: 12.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 11),
                    Row(
                      children: [
                        _meta(
                          Icons.schedule_rounded,
                          '${kitchen.timeMins} mins',
                        ),
                        const SizedBox(width: 16),
                        _meta(
                          Icons.location_on_rounded,
                          '${kitchen.distanceKm} km',
                        ),
                        const Spacer(),
                        _meta(
                          Icons.currency_rupee_rounded,
                          '${kitchen.priceForOne} for one',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniTag(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AppRadius.pill),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Text(
      label,
      style: AppText.body(
        size: 10.5,
        color: color,
      ).copyWith(fontWeight: FontWeight.w800),
    ),
  );

  Widget _meta(IconData icon, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16, color: AppColors.primary),
      const SizedBox(width: 4),
      Text(
        text,
        style: AppText.body(size: 12.5).copyWith(fontWeight: FontWeight.w600),
      ),
    ],
  );
}

/// Dish row used in kitchen menu / search results.
class DishRow extends StatelessWidget {
  final Dish dish;
  final VoidCallback? onTap;
  const DishRow({super.key, required this.dish, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border.withValues(alpha: 0.8)),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (dish.bestseller)
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppGradients.primary,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.white,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'Bestseller',
                              style: AppText.body(
                                color: Colors.white,
                                size: 10.5,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      ),
                    Text(
                      dish.name,
                      style: AppText.h3(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const VegMark(size: 16),
                        const SizedBox(width: 7),
                        Icon(
                          Icons.star_rounded,
                          size: 15,
                          color: AppColors.green,
                        ),
                        Text(
                          dish.rating.toStringAsFixed(1),
                          style: AppText.smallBold(color: AppColors.green),
                        ),
                        if (dish.satvik || dish.jain) ...[
                          const SizedBox(width: 8),
                          Text(
                            [
                              if (dish.satvik) 'Satvik',
                              if (dish.jain) 'Jain',
                            ].join(' • '),
                            style: AppText.smallBold(color: AppColors.primary),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dish.desc,
                      style: AppText.muted(size: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        Text('₹${dish.price}', style: AppText.h3()),
                        if (dish.mrp != null) ...[
                          const SizedBox(width: 7),
                          Text(
                            '₹${dish.mrp}',
                            style: AppText.muted(
                              size: 13,
                            ).copyWith(decoration: TextDecoration.lineThrough),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 112,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: Image.asset(
                        dish.image,
                        width: 112,
                        height: 106,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: -12,
                      left: 14,
                      right: 14,
                      child: AddStepper(dishId: dish.id),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ADD button that becomes − qty + stepper once item is in cart.
class AddStepper extends StatelessWidget {
  final String dishId;
  final double height;
  const AddStepper({super.key, required this.dishId, this.height = 36});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartState,
      builder: (context, _) {
        final qty = cartState.qtyOf(dishId);
        if (qty == 0) {
          return Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              side: const BorderSide(color: AppColors.green, width: 1.4),
            ),
            elevation: 5,
            shadowColor: AppColors.green.withValues(alpha: 0.35),
            child: InkWell(
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              onTap: () => cartState.add(dishId),
              child: SizedBox(
                height: height,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ADD',
                      style: AppText.body(
                        size: 14,
                        color: AppColors.green,
                      ).copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.add_rounded,
                      color: AppColors.green,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return Container(
          height: height,
          decoration: BoxDecoration(
            gradient: AppGradients.primary,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            boxShadow: AppShadows.primary,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _stepBtn(Icons.remove_rounded, () => cartState.decrement(dishId)),
              Text(
                '$qty',
                style: AppText.body(
                  color: Colors.white,
                  size: 15,
                ).copyWith(fontWeight: FontWeight.w900),
              ),
              _stepBtn(Icons.add_rounded, () => cartState.increment(dishId)),
            ],
          ),
        );
      },
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback onTap) => InkWell(
    onTap: onTap,
    customBorder: const CircleBorder(),
    child: SizedBox(
      width: 36,
      height: height,
      child: Icon(icon, color: Colors.white, size: 19),
    ),
  );
}

/// Opens the glossy dish detail bottom sheet.
void showDishSheet(BuildContext context, Dish dish) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _DishSheet(dish: dish),
  );
}

class _DishSheet extends StatefulWidget {
  final Dish dish;
  const _DishSheet({required this.dish});

  @override
  State<_DishSheet> createState() => _DishSheetState();
}

class _DishSheetState extends State<_DishSheet> {
  bool jain = false;
  bool noOnionGarlic = false;
  bool lessSpicy = false;

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;
    final kitchen = MockData.kitchenById(dish.kitchenId);
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                    child: Image.asset(
                      dish.image,
                      height: 240,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Positioned(
                    top: 12,
                    left: 12,
                    child: VegMark(size: 24, filledBg: true),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      elevation: 4,
                      shadowColor: Colors.black.withValues(alpha: 0.18),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.pop(context),
                        child: const SizedBox(
                          width: 42,
                          height: 42,
                          child: Icon(
                            Icons.close_rounded,
                            color: AppColors.ink,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kitchen.name,
                      style: AppText.smallBold(color: AppColors.muted),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Text(dish.name, style: AppText.h1())),
                        RatingPill(dish.rating),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('₹${dish.price}', style: AppText.h2()),
                        if (dish.mrp != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            '₹${dish.mrp}',
                            style: AppText.muted(
                              size: 15,
                            ).copyWith(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${dish.discount} OFF',
                            style: AppText.smallBold(color: AppColors.green),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(dish.desc, style: AppText.body(size: 14.5)),
                    const SizedBox(height: 20),
                    Text('Make it your way', style: AppText.h3()),
                    const SizedBox(height: 10),
                    _customTile(
                      'Jain (no onion, no garlic)',
                      jain,
                      (v) => setState(() => jain = v),
                    ),
                    _customTile(
                      'Satvik, no lasan',
                      noOnionGarlic,
                      (v) => setState(() => noOnionGarlic = v),
                    ),
                    _customTile(
                      'Less spicy',
                      lessSpicy,
                      (v) => setState(() => lessSpicy = v),
                    ),
                    const SizedBox(height: 14),
                    Text('Add a note for the kitchen', style: AppText.h3()),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: TextField(
                        style: AppText.body(),
                        decoration: InputDecoration(
                          hintText: 'e.g. Extra ghee, less sweet…',
                          hintStyle: AppText.muted(),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    GlossyButton(
                      text: 'Add item • ₹${dish.price}',
                      icon: Icons.shopping_bag_outlined,
                      onTap: () {
                        cartState.add(dish.id);
                        Navigator.pop(context);
                        showAppSnack(
                          context,
                          '${dish.name} added to cart',
                          icon: Icons.check_circle_rounded,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _customTile(String label, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: value ? AppColors.cream : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: value ? AppColors.primary : const Color(0xFFDFCDB2),
          width: 1.3,
        ),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppText.body(size: 14))),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withValues(alpha: 0.35),
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFC9B096),
          ),
        ],
      ),
    );
  }
}
