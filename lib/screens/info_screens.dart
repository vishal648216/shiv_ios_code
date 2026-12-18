import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Contact & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          Text(
            'We are happy to help, 7 AM – 11 PM, every day.',
            style: AppText.muted(size: 14),
          ),
          const SizedBox(height: 18),
          _card(
            icon: Icons.location_on_rounded,
            title: 'Registered Kitchen & Operations Hub',
            body: 'Tower 2, Infocity IT Park,\nGandhinagar, Gujarat — 382007',
          ),
          _card(
            icon: Icons.phone_rounded,
            title: 'Customer Care Helpline',
            body: '+91 96375 72750',
            action: 'Call now',
            onAction: () => showAppSnack(
              context,
              'Calling +91 96375 72750…',
              icon: Icons.call_rounded,
            ),
          ),
          _card(
            icon: Icons.chat_rounded,
            title: 'WhatsApp Support',
            body: 'Chat with us for order help & grievances',
            action: 'Open WhatsApp',
            onAction: () => showAppSnack(
              context,
              'WhatsApp opens in the next phase',
              icon: Icons.chat_rounded,
            ),
          ),
          _card(
            icon: Icons.mail_rounded,
            title: 'Order & Partner Support Email',
            body: 'food@shivonlineservice.com',
            action: 'Send email',
            onAction: () => showAppSnack(
              context,
              'Opening mail app…',
              icon: Icons.mail_rounded,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_rounded,
                  color: AppColors.gold,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grievance Officer (Consumer Protection)',
                        style: AppText.h3(),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'grievance@shivonlineservice.in\nFSSAI Lic: 10721014000382 • GSTIN: 24AAACS9920K1ZX',
                        style: AppText.muted(size: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlossyButton(
            text: 'Track My Order',
            icon: Icons.location_searching_rounded,
            onTap: () => showAppSnack(
              context,
              'Use the tracking screen after placing an order',
              icon: Icons.info_outline_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({
    required IconData icon,
    required String title,
    required String body,
    String? action,
    VoidCallback? onAction,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              gradient: AppGradients.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.h3()),
                const SizedBox(height: 3),
                Text(body, style: AppText.muted(size: 13.5)),
                if (action != null) ...[
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: onAction,
                    child: Text(action, style: AppText.smallBold()),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PolicyScreen extends StatelessWidget {
  final String title;
  const PolicyScreen({super.key, required this.title});

  static const _bodies = <String, List<(String, String)>>{
    'Privacy Policy': [
      (
        '1. Information we collect',
        'We collect your name, phone, email, delivery address and order history to deliver food and improve your experience. Location is used only to show nearby kitchens and complete delivery.',
      ),
      (
        '2. How we use it',
        'Your data is used for orders, delivery updates, offers and customer support. We never sell your personal information.',
      ),
      (
        '3. Your rights',
        'You may request access, correction or deletion of your data at any time from the Help section or grievance@shivonlineservice.in.',
      ),
      (
        '4. Security',
        'Payments are processed through secure, PCI-compliant gateways. We do not store full card details on our servers.',
      ),
    ],
    'Terms of Service': [
      (
        '1. Using ShivOnlineService',
        'By ordering, you confirm you are ordering for personal consumption and will provide a correct delivery address and reachable phone number.',
      ),
      (
        '2. Food & quality',
        'All kitchens are FSSAI-registered pure veg partners. If an item arrives damaged, please report it within 30 minutes for a resolution.',
      ),
      (
        '3. Pricing',
        'Prices include applicable taxes unless shown separately in your bill. Offers are subject to kitchen participation.',
      ),
      (
        '4. Accounts',
        'You are responsible for activity under your account. Please keep your password confidential.',
      ),
    ],
    'Cancellation & Refund Policy': [
      (
        '1. Cancellation by you',
        'Orders can be cancelled free of charge before the kitchen starts preparation. After preparation begins, cancellation may not be possible.',
      ),
      (
        '2. Cancellation by kitchen',
        'If a kitchen cancels your order, you will receive a full refund to the original payment method.',
      ),
      (
        '3. Missing or wrong items',
        'Report missing/wrong items within 30 minutes of delivery and we will refund or replace as appropriate.',
      ),
      (
        '4. Refund timelines',
        'Refunds reflect in 3–5 business days for cards, and 1–2 business days for UPI wallets, depending on your bank.',
      ),
    ],
    'Delivery & Serviceability Policy': [
      (
        '1. Service areas',
        'We deliver across Gandhinagar zones including Kudasan, Infocity, Sector 21 and nearby areas within each kitchen’s radius.',
      ),
      (
        '2. Delivery charges',
        'Delivery fee is calculated by distance. Orders above ₹499 from eligible kitchens get free delivery.',
      ),
      (
        '3. Timings',
        'Most kitchens deliver between 7 AM and 11 PM. Live farsan and sweets timings may vary by kitchen.',
      ),
      (
        '4. Address accuracy',
        'Please pin your exact location and add flat/landmark details so our rider can find you quickly.',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final sections = _bodies[title] ?? _bodies['Privacy Policy']!;
    return Scaffold(
      appBar: AppBar(leading: const CircleBackButton(), title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: AppGradients.primarySoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_rounded,
                  color: AppColors.primary,
                  size: 22,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    'ShivOnlineService • 100% Shuddh Shakahari Food Delivery, Gandhinagar',
                    style: AppText.body(
                      size: 13.5,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final s in sections) ...[
            Text(s.$1, style: AppText.h3()),
            const SizedBox(height: 6),
            Text(
              s.$2,
              style: AppText.body(
                size: 14.5,
                color: AppColors.ink.withValues(alpha: 0.82),
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            'Last updated: December 2026 • Questions? Contact food@shivonlineservice.com',
            style: AppText.muted(size: 12.5),
          ),
        ],
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        Icons.local_offer_rounded,
        AppColors.primary,
        '50% OFF on your first thali',
        'Use code WELCOME50 on Shreeji Gujarati Thali. Today only!',
        '12m ago',
      ),
      (
        Icons.check_circle_rounded,
        AppColors.green,
        'Order delivered',
        'Your Pav Bhaji order was delivered. Rate your meal!',
        '1h ago',
      ),
      (
        Icons.storefront_rounded,
        AppColors.gold,
        'Live Farsan is now open',
        'Fresh khaman made to order near Infocity. Under 30 mins.',
        '3h ago',
      ),
      (
        Icons.delivery_dining_rounded,
        AppColors.primary,
        'Free delivery weekend',
        'Free delivery on all Satvik & Jain kitchens this Sunday.',
        'Yesterday',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () =>
                showAppSnack(context, 'All notifications marked as read'),
            child: Text('Mark all read', style: AppText.smallBold(size: 12.5)),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 11),
        itemBuilder: (_, i) {
          final n = items[i];
          return Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
              boxShadow: AppShadows.soft,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: n.$2.withValues(alpha: 0.13),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(n.$1, color: n.$2, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(n.$3, style: AppText.h3())),
                          Text(n.$5, style: AppText.muted(size: 11.5)),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(n.$4, style: AppText.muted(size: 13)),
                    ],
                  ),
                ),
                if (i < 2) ...[
                  const SizedBox(width: 6),
                  Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Simple gate page for partner portals (matches website behaviour):
/// shows Sign in / Register actions; dashboard comes in the next phase.
class PartnerGateScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const PartnerGateScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const CircleBackButton(), title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 108,
                height: 108,
                decoration: BoxDecoration(
                  gradient: AppGradients.primarySoft,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: AppShadows.card,
                ),
                child: Icon(icon, size: 48, color: AppColors.primary),
              ),
              const SizedBox(height: 22),
              Text(title, style: AppText.h1(), textAlign: TextAlign.center),
              const SizedBox(height: 9),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: AppText.muted(size: 14.5),
              ),
              const SizedBox(height: 26),
              GlossyButton(
                text: 'Sign in',
                icon: Icons.login_rounded,
                onTap: () => showAppSnack(
                  context,
                  '$title sign-in screen is part of the partner flow (next phase)',
                  icon: Icons.lock_rounded,
                ),
              ),
              const SizedBox(height: 12),
              SecondaryButton(
                text: title.contains('Kitchen')
                    ? 'Register Kitchen'
                    : title.contains('Delivery')
                    ? 'Register as Rider'
                    : 'Request Access',
                onTap: () => showAppSnack(
                  context,
                  'Partner registration opens in the next phase',
                  icon: Icons.info_outline_rounded,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
