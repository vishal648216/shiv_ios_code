import 'package:flutter_test/flutter_test.dart';
import 'package:shiv_online_service_app/data/mock_data.dart';
import 'package:shiv_online_service_app/state/cart_state.dart';

void main() {
  test('CartState add, quantity and subtotal work', () {
    final cart = CartState();
    final thali = MockData.dishes.first;

    cart.add(thali.id);
    cart.add(thali.id);
    expect(cart.count, 2);
    expect(cart.qtyOf(thali.id), 2);
    expect(cart.subtotal, thali.price * 2);

    cart.decrement(thali.id);
    expect(cart.count, 1);

    cart.clear();
    expect(cart.isEmpty, isTrue);
    expect(cart.subtotal, 0);
  });

  test('Mock data has kitchens and dishes for every kitchen', () {
    expect(MockData.kitchens.length, greaterThanOrEqualTo(8));
    for (final k in MockData.kitchens) {
      expect(MockData.dishesOf(k.id), isNotEmpty, reason: k.name);
    }
  });
}
