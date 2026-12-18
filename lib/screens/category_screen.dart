import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import '../widgets/common_widgets.dart';
import 'kitchen_detail_screen.dart';

/// Listing page for one specialty category (same as tapping a
/// category tile on Home).
class CategoryScreen extends StatelessWidget {
  final Category category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final list = category.id == 'all'
        ? MockData.kitchens
        : MockData.kitchens.where((k) => k.categoryId == category.id).toList();

    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(category.name),
            Text(
              '${list.length} kitchens delivering near you',
              style: AppText.muted(size: 12),
            ),
          ],
        ),
      ),
      body: list.isEmpty
          ? const EmptyState(
              icon: Icons.restaurant_outlined,
              title: 'No kitchens here yet',
              message:
                  'We are adding more pure veg kitchens in this area soon.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, i) => Reveal(
                index: i,
                child: KitchenCard(
                  kitchen: list[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => KitchenDetailScreen(kitchen: list[i]),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
