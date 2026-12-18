import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import '../theme/responsive.dart';
import '../widgets/common_widgets.dart';
import 'auth_screens.dart';
import 'cart_checkout_screens.dart';
import 'info_screens.dart';

class _Order {
  final String id, kitchen, items, date, image;
  final int total;
  const _Order(
    this.id,
    this.kitchen,
    this.items,
    this.date,
    this.total,
    this.image,
  );
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  static const _orders = [
    _Order(
      'ORD7821',
      'Shreeji Gujarati Thali',
      'Premium Thali ×1, Mini Thali ×1',
      'Today, 1:05 PM',
      598,
      Img.banner,
    ),
    _Order(
      'ORD7710',
      'Shiv Pav Bhaji Center',
      'Amul Butter Pav Bhaji ×2',
      'Yesterday, 8:40 PM',
      358,
      Img.pavBhaji,
    ),
    _Order(
      'ORD7602',
      'Gir Ghee Mithai House',
      'Mysore Pak 500g ×1',
      '12 Dec, 11:20 AM',
      399,
      Img.sweets,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        18,
        18,
        18,
        AppResponsive.bottomNavClearance(context),
      ),
      children: [
        Text('My Orders', style: AppText.h1()),
        const SizedBox(height: 4),
        Text(
          'Track, reorder and download receipts',
          style: AppText.muted(size: 13.5),
        ),
        const SizedBox(height: 18),
        for (int i = 0; i < _orders.length; i++) ...[
          if (i > 0) const SizedBox(height: 14),
          Reveal(index: i, child: _orderCard(context, _orders[i])),
        ],
      ],
    );
  }

  Widget _orderCard(BuildContext context, _Order o) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset(
                  o.image,
                  width: 54,
                  height: 54,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(o.kitchen, style: AppText.h3()),
                    Text('${o.id} • ${o.date}', style: AppText.muted(size: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: AppColors.green.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  'Delivered',
                  style: AppText.body(
                    size: 11,
                    color: AppColors.green,
                  ).copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              const VegMark(size: 15),
              const SizedBox(width: 8),
              Expanded(child: Text(o.items, style: AppText.muted(size: 13.5))),
              Text('₹${o.total}', style: AppText.h3()),
            ],
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _receipt(context, o),
                  icon: const Icon(Icons.receipt_long_rounded, size: 17),
                  label: const Text('Receipt'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(99),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    // Reorder the kitchen's bestseller into the cart (UI flow)
                    final dishes = MockData.dishesOf(
                      MockData.kitchens
                          .firstWhere(
                            (k) => k.name == o.kitchen,
                            orElse: () => MockData.kitchens.first,
                          )
                          .id,
                    );
                    if (dishes.isNotEmpty) cartState.add(dishes.first.id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    );
                  },
                  icon: const Icon(Icons.replay_rounded, size: 17),
                  label: const Text('Reorder'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(99),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _receipt(BuildContext context, _Order o) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text('Order Receipt', style: AppText.h2())),
            const SizedBox(height: 4),
            Center(
              child: Text(
                '${o.id} • ${o.date}',
                style: AppText.muted(size: 12.5),
              ),
            ),
            const SizedBox(height: 16),
            _r('Kitchen', o.kitchen),
            _r('Items', o.items),
            _r('Paid via', 'UPI (UI demo)'),
            const Divider(height: 20),
            _r('Total paid', '₹${o.total}', bold: true),
            const SizedBox(height: 14),
            GlossyButton(text: 'Done', onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  Widget _r(String l, String v, {bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Text(l, style: AppText.muted(size: 13.5)),
        const Spacer(),
        Text(v, style: bold ? AppText.h3() : AppText.body(size: 13.5)),
      ],
    ),
  );
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _lang = 'EN';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        18,
        18,
        18,
        AppResponsive.bottomNavClearance(context),
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: AppGradients.primary,
            borderRadius: BorderRadius.circular(28),
            boxShadow: AppShadows.primary,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                right: -30,
                top: -30,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.16),
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.7),
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'AP',
                        style: AppText.h2(color: AppColors.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aarav Patel',
                          style: AppText.body(
                            color: Colors.white,
                            size: 19,
                          ).copyWith(fontWeight: FontWeight.w900),
                        ),
                        Text(
                          '+91 98765 43210 • you@example.com',
                          style: AppText.body(
                            color: Colors.white.withValues(alpha: 0.9),
                            size: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionHeader(title: 'My account'),
        const SizedBox(height: 12),
        _menuCard([
          _tile(
            Icons.location_on_rounded,
            'Saved Addresses',
            'Home, Office in Kudasan & Infocity',
            () {
              showAppSnack(
                context,
                '3 saved addresses near Kudasan',
                icon: Icons.location_on_rounded,
              );
            },
          ),
          _tile(
            Icons.notifications_rounded,
            'Notifications',
            'Offers, order updates & more',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
          ),
          _tile(
            Icons.language_rounded,
            'Language',
            'English, ગુજરાતી, हिंदी',
            null,
            trailing: _langSelector(),
          ),
        ]),
        const SizedBox(height: 20),
        const SectionHeader(title: 'Help & policies'),
        const SizedBox(height: 12),
        _menuCard([
          _tile(
            Icons.support_agent_rounded,
            'Contact & Support',
            'Call, WhatsApp & email us',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactScreen()),
              );
            },
          ),
          _tile(Icons.shield_rounded, 'Privacy Policy (DPDP)', null, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PolicyScreen(title: 'Privacy Policy'),
              ),
            );
          }),
          _tile(Icons.description_rounded, 'Terms of Service', null, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PolicyScreen(title: 'Terms of Service'),
              ),
            );
          }),
          _tile(
            Icons.currency_rupee_rounded,
            'Cancellation & Refund Policy',
            null,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const PolicyScreen(title: 'Cancellation & Refund Policy'),
                ),
              );
            },
          ),
          _tile(
            Icons.delivery_dining_rounded,
            'Delivery & Serviceability',
            null,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PolicyScreen(
                    title: 'Delivery & Serviceability Policy',
                  ),
                ),
              );
            },
          ),
        ]),
        const SizedBox(height: 20),
        const SectionHeader(
          title: 'Partner workspaces',
          subtitle: 'Kitchen, delivery & admin portals',
        ),
        const SizedBox(height: 12),
        _menuCard([
          _tile(
            Icons.storefront_rounded,
            'Kitchen Partner Portal',
            'Sign in or register a new kitchen',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PartnerGateScreen(
                    title: 'Kitchen Partner Portal',
                    subtitle:
                        'Sign in with your Kitchen Owner account or register a new kitchen.',
                    icon: Icons.storefront_rounded,
                  ),
                ),
              );
            },
          ),
          _tile(
            Icons.delivery_dining_rounded,
            'Delivery Partner App',
            'Rider sign in & registration',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PartnerGateScreen(
                    title: 'Delivery Partner App',
                    subtitle: 'Sign in or register as a delivery rider.',
                    icon: Icons.delivery_dining_rounded,
                  ),
                ),
              );
            },
          ),
          _tile(
            Icons.admin_panel_settings_rounded,
            'Platform Admin',
            'Invite only',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PartnerGateScreen(
                    title: 'Platform Admin',
                    subtitle:
                        'Invite-only workspace. Sign in with an authorised admin account.',
                    icon: Icons.admin_panel_settings_rounded,
                  ),
                ),
              );
            },
          ),
        ]),
        const SizedBox(height: 22),
        SecondaryButton(
          text: 'Sign Out',
          icon: Icons.logout_rounded,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: Text(
            'ShivOnlineService • FSSAI Lic: 10721014000382\nMade with care in Gandhinagar, Gujarat',
            textAlign: TextAlign.center,
            style: AppText.muted(size: 12),
          ),
        ),
      ],
    );
  }

  Widget _langSelector() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final l in ['EN', 'ગુજ', 'हिं'])
            GestureDetector(
              onTap: () => setState(() => _lang = l),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: _lang == l ? AppGradients.primary : null,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  boxShadow: _lang == l ? AppShadows.primary : null,
                ),
                child: Text(
                  l,
                  style: AppText.body(
                    size: 12.5,
                    color: _lang == l ? Colors.white : AppColors.ink,
                  ).copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _menuCard(List<Widget> children) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      border: Border.all(color: AppColors.border),
      boxShadow: AppShadows.soft,
    ),
    child: Column(
      children: [
        for (int i = 0; i < children.length; i++) ...[
          if (i > 0) const Divider(height: 1, indent: 62, endIndent: 16),
          children[i],
        ],
      ],
    ),
  );

  Widget _tile(
    IconData icon,
    String title,
    String? sub,
    VoidCallback? onTap, {
    Widget? trailing,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: AppGradients.primarySoft,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.h3()),
                  if (sub != null) Text(sub, style: AppText.muted(size: 12.5)),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppColors.faint,
              ),
          ],
        ),
      ),
    );
  }
}
