import 'dart:ui';
import 'package:flutter/material.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import 'cart_checkout_screens.dart';
import 'home_screen.dart';
import 'orders_profile_screens.dart';
import 'search_screen.dart';

/// Main shell with glossy glass bottom navigation (Home / Search /
/// Orders / Profile) and a floating cart bar when items are added.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _tabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.search_rounded, 'Search'),
    (Icons.receipt_long_rounded, 'Orders'),
    (Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _index,
            children: const [
              HomeScreen(),
              SearchScreen(),
              OrdersScreen(),
              ProfileScreen(),
            ],
          ),
          // floating cart bar (hidden on Orders/Profile tabs)
          if (_index < 2)
            Positioned(
              left: 16,
              right: 16,
              bottom: 104,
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
                      height: 56,
                      padding: const EdgeInsets.symmetric(horizontal: 19),
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        boxShadow: AppShadows.primary,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.shopping_bag_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 9),
                          Text(
                            '${cartState.count} item${cartState.count > 1 ? 's' : ''} in cart',
                            style: AppText.body(
                              color: Colors.white,
                              size: 14.5,
                            ).copyWith(fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          Text(
                            'View Cart • ₹${cartState.subtotal}',
                            style: AppText.body(
                              color: Colors.white,
                              size: 14.5,
                            ).copyWith(fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 19,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          Positioned(left: 16, right: 16, bottom: 16, child: _bottomNav()),
        ],
      ),
    );
  }

  Widget _bottomNav() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withValues(alpha: 0.8)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              for (int i = 0; i < _tabs.length; i++)
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _index = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOut,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: _index == i ? AppGradients.primary : null,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: _index == i ? AppShadows.primary : null,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _tabs[i].$1,
                            size: 21,
                            color: _index == i ? Colors.white : AppColors.muted,
                          ),
                          if (_index == i) ...[
                            const SizedBox(width: 6),
                            Text(
                              _tabs[i].$2,
                              style: AppText.body(
                                color: Colors.white,
                                size: 13.5,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
