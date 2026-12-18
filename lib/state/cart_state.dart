import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';

/// Very small cart state for the UI phase.
/// Kept intentionally simple (ChangeNotifier) — can be swapped with
/// Provider/Riverpod later when the real API is connected.
class CartState extends ChangeNotifier {
  final Map<String, int> _items = {};

  Map<String, int> get items => Map.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get count => _items.values.fold(0, (a, b) => a + b);

  int qtyOf(String dishId) => _items[dishId] ?? 0;

  int get subtotal => _items.entries.fold(
    0,
    (sum, e) => sum + MockData.dishById(e.key).price * e.value,
  );

  int get mrpTotal => _items.entries.fold(
    0,
    (sum, e) =>
        sum +
        (MockData.dishById(e.key).mrp ?? MockData.dishById(e.key).price) *
            e.value,
  );

  void add(String dishId) {
    _items[dishId] = (_items[dishId] ?? 0) + 1;
    notifyListeners();
  }

  void setQty(String dishId, int qty) {
    if (qty <= 0) {
      _items.remove(dishId);
    } else {
      _items[dishId] = qty;
    }
    notifyListeners();
  }

  void increment(String dishId) => add(dishId);

  void decrement(String dishId) => setQty(dishId, qtyOf(dishId) - 1);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Single global instance used across the UI.
final CartState cartState = CartState();
