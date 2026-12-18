import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import '../widgets/common_widgets.dart';
import 'category_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  final List<String> _recent = ['Gujarati Thali', 'Pav Bhaji'];

  List<Dish> get _results {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return MockData.dishes
        .where(
          (d) =>
              d.name.toLowerCase().contains(q) ||
              d.desc.toLowerCase().contains(q) ||
              d.section.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Search'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
        children: [
          SearchBox(
            autofocus: true,
            hint: 'Search thali, pav bhaji, farsan, sweets…',
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 20),
          if (_query.trim().isNotEmpty) ...[
            SectionHeader(
              title: 'Results for “$_query”',
              subtitle: '${_results.length} dishes found',
            ),
            const SizedBox(height: 14),
            if (_results.isEmpty)
              const EmptyState(
                icon: Icons.search_off_rounded,
                title: 'Nothing found',
                message: 'Try “thali”, “khaman”, “pav bhaji” or “lassi”.',
              )
            else
              for (int i = 0; i < _results.length; i++) ...[
                if (i > 0) const SizedBox(height: 14),
                Reveal(
                  index: i,
                  child: DishRow(
                    dish: _results[i],
                    onTap: () => showDishSheet(context, _results[i]),
                  ),
                ),
              ],
          ] else ...[
            SectionHeader(
              title: 'Recent searches',
              actionText: 'Clear all',
              onAction: () => setState(_recent.clear),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 9,
              runSpacing: 9,
              children: [
                for (final r in _recent)
                  GlossyChip(
                    label: r,
                    icon: Icons.history_rounded,
                    selected: false,
                    onTap: () => setState(() => _query = r),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            const SectionHeader(
              title: 'Trending in Gandhinagar',
              subtitle: 'Most ordered pure veg right now',
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 168,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.trendingSearches.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (_, i) {
                  final term = MockData.trendingSearches[i];
                  final dish = MockData.dishes.firstWhere(
                    (d) =>
                        d.name.toLowerCase().contains(
                          term.split(' ').last.toLowerCase(),
                        ) ||
                        d.section.toLowerCase().contains(
                          term.split(' ').last.toLowerCase(),
                        ),
                    orElse: () => MockData.dishes[i % MockData.dishes.length],
                  );
                  return GestureDetector(
                    onTap: () => setState(() => _query = term),
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                        boxShadow: AppShadows.card,
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            child: Image.asset(dish.image, fit: BoxFit.cover),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              gradient: AppGradients.bottomFade,
                            ),
                          ),
                          Positioned(
                            left: 12,
                            bottom: 12,
                            right: 12,
                            child: Text(
                              term,
                              style: AppText.body(
                                color: Colors.white,
                                size: 15,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 10,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const VegMark(size: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 26),
            const SectionHeader(title: 'Browse categories'),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.55,
              ),
              itemCount: MockData.categories.length - 1,
              itemBuilder: (_, i) {
                final c = MockData.categories[i + 1];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryScreen(category: c),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      boxShadow: AppShadows.card,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          child: Image.asset(c.image, fit: BoxFit.cover),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: AppGradients.bottomFade,
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                        ),
                        Positioned(
                          left: 13,
                          bottom: 11,
                          right: 13,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.name,
                                style: AppText.body(
                                  color: Colors.white,
                                  size: 14.5,
                                ).copyWith(fontWeight: FontWeight.w800),
                              ),
                              Text(
                                c.sub,
                                style: AppText.body(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  size: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
