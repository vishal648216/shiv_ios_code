import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import '../widgets/common_widgets.dart';
import '../widgets/fake_map.dart';
import 'info_screens.dart';

class BillSummary {
  final int subtotal, mrpTotal, deliveryFee, gst, discount, total;
  const BillSummary(
    this.subtotal,
    this.mrpTotal,
    this.deliveryFee,
    this.gst,
    this.discount,
    this.total,
  );

  factory BillSummary.fromCart(bool couponApplied) {
    final sub = cartState.subtotal;
    final mrp = cartState.mrpTotal;
    final fee = sub == 0 ? 0 : (sub >= 499 ? 0 : 35);
    final gst = (sub * 0.05).round();
    final coupon = couponApplied && sub >= 299 ? 50 : 0;
    final discount = (mrp - sub) + coupon;
    return BillSummary(sub, mrp, fee, gst, discount, sub + fee + gst - coupon);
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _coupon = false;
  final TextEditingController _couponCtrl = TextEditingController(
    text: 'WELCOME50',
  );

  @override
  void dispose() {
    _couponCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Your Food Cart'),
        actions: [
          if (!cartState.isEmpty)
            TextButton(
              onPressed: () => setState(cartState.clear),
              child: Text(
                'Clear',
                style: AppText.smallBold(color: AppColors.error),
              ),
            ),
        ],
      ),
      body: AnimatedBuilder(
        animation: cartState,
        builder: (context, _) {
          if (cartState.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_bag_outlined,
              title: 'Your food cart is empty',
              message:
                  'Explore pure veg Gujarati thalis, Kathiyawadi specials and Desi Ghee sweets.',
              buttonText: 'Browse Kitchens',
              onButton: () => Navigator.popUntil(context, (r) => r.isFirst),
            );
          }
          final bill = BillSummary.fromCart(_coupon);
          final entries = cartState.items.entries.toList();
          final kitchen = MockData.kitchenById(
            MockData.dishById(entries.first.key).kitchenId,
          );

          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  gradient: AppGradients.green,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.green.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.savings_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        bill.mrpTotal > bill.subtotal
                            ? 'You are saving ₹${bill.discount} on this order'
                            : 'Great choice! Fresh & hot from ${kitchen.name}',
                        style: AppText.body(
                          color: Colors.white,
                          size: 13,
                        ).copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      kitchen.image,
                      width: 46,
                      height: 46,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(kitchen.name, style: AppText.h3()),
                        Text(kitchen.area, style: AppText.muted(size: 12.5)),
                      ],
                    ),
                  ),
                  const VegMark(size: 20),
                ],
              ),
              const SizedBox(height: 14),
              for (int i = 0; i < entries.length; i++) ...[
                if (i > 0) const SizedBox(height: 6),
                _cartRow(MockData.dishById(entries[i].key), entries[i].value),
              ],
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: TextField(
                  style: AppText.body(),
                  decoration: InputDecoration(
                    hintText: 'Any cooking instruction? (optional)',
                    hintStyle: AppText.muted(size: 13.5),
                    icon: const Icon(
                      Icons.edit_note_rounded,
                      color: AppColors.primary,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeader(title: 'Offers & coupon'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppShadows.soft,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_offer_rounded,
                      color: AppColors.primary,
                      size: 21,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _couponCtrl,
                        style: AppText.body().copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          hintText: 'Coupon code',
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        final code = _couponCtrl.text.trim().toUpperCase();
                        if (code == 'WELCOME50') {
                          setState(() => _coupon = true);
                          showAppSnack(
                            context,
                            'WELCOME50 applied — ₹50 OFF',
                            icon: Icons.check_circle_rounded,
                          );
                        } else {
                          showAppSnack(
                            context,
                            'Coupon not valid for this cart',
                            icon: Icons.error_outline_rounded,
                          );
                        }
                      },
                      child: Text('APPLY', style: AppText.smallBold()),
                    ),
                  ],
                ),
              ),
              if (_coupon)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '✓ WELCOME50 applied — ₹50 discount unlocked',
                    style: AppText.smallBold(color: AppColors.green),
                  ),
                ),
              const SizedBox(height: 20),
              const SectionHeader(title: 'Bill details'),
              const SizedBox(height: 12),
              _billCard(bill),
              const SizedBox(height: 22),
              GlossyButton(
                text: 'Proceed to Checkout • ₹${bill.total}',
                icon: Icons.arrow_forward_rounded,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _cartRow(Dish dish, int qty) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.8)),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: Image.asset(
              dish.image,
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
                Text(
                  dish.name,
                  style: AppText.body(size: 14.5),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text('₹${dish.price} × $qty', style: AppText.muted(size: 12.5)),
              ],
            ),
          ),
          SizedBox(width: 104, child: AddStepper(dishId: dish.id, height: 34)),
          const SizedBox(width: 12),
          SizedBox(
            width: 62,
            child: Text(
              '₹${dish.price * qty}',
              textAlign: TextAlign.right,
              style: AppText.h3(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _billCard(BillSummary b) {
    Widget row(String l, String v, {bool bold = false, bool green = false}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l,
                  style: bold
                      ? AppText.h3()
                      : AppText.body(size: 14, color: AppColors.muted),
                ),
              ),
              Text(
                v,
                style: bold
                    ? AppText.h3()
                    : AppText.body(
                        size: 14,
                        color: green ? AppColors.green : AppColors.ink,
                      ),
              ),
            ],
          ),
        );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          row('Item total', '₹${b.subtotal}'),
          if (b.mrpTotal > b.subtotal)
            row('Item discount', '− ₹${b.mrpTotal - b.subtotal}', green: true),
          row(
            'Delivery fee',
            b.deliveryFee == 0 ? 'FREE' : '₹${b.deliveryFee}',
            green: b.deliveryFee == 0,
          ),
          row('GST & restaurant charges (5%)', '₹${b.gst}'),
          if (_coupon && b.subtotal >= 299)
            row('Coupon WELCOME50', '− ₹50', green: true),
          const Divider(height: 18),
          row('To pay', '₹${b.total}', bold: true),
        ],
      ),
    );
  }
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _pay = 0;

  @override
  Widget build(BuildContext context) {
    final bill = BillSummary.fromCart(true);
    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Checkout'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
        children: [
          const SectionHeader(title: 'Delivering to'),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppGradients.primarySoft,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    gradient: AppGradients.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.home_rounded,
                    color: Colors.white,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Home — Kudasan', style: AppText.h3()),
                      Text(
                        'Flat 402, Tower B, Kudasan, Gandhinagar 382421\nNear Urjanagar Circle',
                        style: AppText.muted(size: 13),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => showAppSnack(
                    context,
                    'Address picker opens here in the next phase',
                  ),
                  child: Text('Change', style: AppText.smallBold()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Payment method'),
          const SizedBox(height: 12),
          _payTile(
            0,
            Icons.phone_android_rounded,
            'UPI',
            'GPay, PhonePe, Paytm & more',
            badge: 'RECOMMENDED',
          ),
          _payTile(
            1,
            Icons.credit_card_rounded,
            'Credit / Debit Card',
            'Visa, Mastercard, RuPay',
          ),
          _payTile(
            2,
            Icons.money_rounded,
            'Cash on Delivery',
            'Pay when your food arrives',
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Order summary'),
          const SizedBox(height: 12),
          for (final e in cartState.items.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const VegMark(size: 15),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      '${MockData.dishById(e.key).name} × ${e.value}',
                      style: AppText.body(size: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '₹${MockData.dishById(e.key).price * e.value}',
                    style: AppText.h3(),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Text('Total to pay', style: AppText.h3()),
                const Spacer(),
                Text(
                  '₹${bill.total}',
                  style: AppText.h2(color: AppColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          GlossyButton(
            text: 'Place Order • ₹${bill.total}',
            icon: Icons.lock_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TrackingScreen()),
              );
            },
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.shield_rounded,
                size: 15,
                color: AppColors.green,
              ),
              const SizedBox(width: 6),
              Text(
                'Safe & secure payments • 100% Pure Veg promise',
                style: AppText.muted(size: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _payTile(
    int i,
    IconData icon,
    String title,
    String sub, {
    String? badge,
  }) {
    final sel = _pay == i;
    return GestureDetector(
      onTap: () => setState(() => _pay = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: sel ? AppColors.cream : Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: sel ? AppColors.primary : AppColors.border,
            width: sel ? 1.8 : 1.2,
          ),
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: sel ? AppGradients.primary : null,
                color: sel ? null : AppColors.cream,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                icon,
                color: sel ? Colors.white : AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: AppText.h3()),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2.5,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppGradients.green,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            badge,
                            style: AppText.body(
                              color: Colors.white,
                              size: 9,
                            ).copyWith(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(sub, style: AppText.muted(size: 12.5)),
                ],
              ),
            ),
            Icon(
              sel
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: sel ? AppColors.primary : AppColors.faint,
              size: 23,
            ),
          ],
        ),
      ),
    );
  }
}

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const steps = [
      (
        'Order placed',
        'We have received your order',
        Icons.receipt_long_rounded,
      ),
      (
        'Preparing your food',
        'Kitchen is cooking it fresh & hot',
        Icons.soup_kitchen_rounded,
      ),
      (
        'Picked up by rider',
        'Your order is on the way',
        Icons.delivery_dining_rounded,
      ),
      ('Delivered', 'Enjoy your meal!', Icons.home_rounded),
    ];
    const current = 1;

    return Scaffold(
      appBar: AppBar(
        leading: const CircleBackButton(),
        title: const Text('Track Order'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ContactScreen()),
            ),
            icon: const Icon(Icons.support_agent_rounded, size: 18),
            label: Text(
              'Help',
              style: AppText.smallBold(color: AppColors.primary),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
        children: [
          const FakeMap(height: 220, showPin: false, topRight: null),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              gradient: AppGradients.primary,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              boxShadow: AppShadows.primary,
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  child: const Icon(
                    Icons.soup_kitchen_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Arriving in 18 mins',
                        style: AppText.body(
                          color: Colors.white,
                          size: 17,
                        ).copyWith(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        'Preparing fresh at Shreeji Gujarati Thali',
                        style: AppText.body(
                          color: Colors.white.withValues(alpha: 0.88),
                          size: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const VegMark(size: 24, filledBg: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
              boxShadow: AppShadows.soft,
            ),
            child: Column(
              children: [
                for (int i = 0; i < steps.length; i++) ...[
                  if (i > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(left: 21),
                        width: 3,
                        height: 26,
                        color: i <= current
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: i <= current ? AppGradients.primary : null,
                          color: i <= current ? null : AppColors.cream,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: i <= current
                                ? Colors.transparent
                                : AppColors.border,
                          ),
                        ),
                        child: Icon(
                          steps[i].$3,
                          size: 20,
                          color: i <= current ? Colors.white : AppColors.faint,
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              steps[i].$1,
                              style: i == current
                                  ? AppText.h3(color: AppColors.primary)
                                  : AppText.h3(),
                            ),
                            Text(steps[i].$2, style: AppText.muted(size: 12.5)),
                          ],
                        ),
                      ),
                      if (i < current)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.green,
                          size: 21,
                        ),
                      if (i == current)
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
              boxShadow: AppShadows.soft,
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    gradient: AppGradients.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'RK',
                      style: AppText.h3(color: AppColors.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ramesh Kumar', style: AppText.h3()),
                      Text(
                        'Your delivery partner • ★ 4.9',
                        style: AppText.muted(size: 12.5),
                      ),
                    ],
                  ),
                ),
                _roundAction(Icons.phone_rounded, () {
                  showAppSnack(
                    context,
                    'Calling rider… (UI only)',
                    icon: Icons.phone_rounded,
                  );
                }),
                const SizedBox(width: 9),
                _roundAction(Icons.chat_rounded, () {
                  showAppSnack(
                    context,
                    'Chat opens in the next phase',
                    icon: Icons.chat_rounded,
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.lock_rounded,
                  color: AppColors.primary,
                  size: 22,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Delivery OTP', style: AppText.h3()),
                      Text(
                        'Share this code with your rider',
                        style: AppText.muted(size: 12.5),
                      ),
                    ],
                  ),
                ),
                Text(
                  '4821',
                  style: AppText.h1(
                    color: AppColors.primary,
                  ).copyWith(letterSpacing: 4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SecondaryButton(
            text: 'Back to Home',
            icon: Icons.home_outlined,
            onTap: () => Navigator.popUntil(context, (r) => r.isFirst),
          ),
        ],
      ),
    );
  }

  Widget _roundAction(IconData icon, VoidCallback onTap) => Material(
    color: AppColors.cream,
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    ),
  );
}
