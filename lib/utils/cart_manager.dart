import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  final String size;
  final String grind;
  int qty;

  CartItem({
    required this.product,
    required this.size,
    required this.grind,
    this.qty = 1,
  });

  String get key => '${product.id}_${size}_$grind';

  double get totalPrice => product.price * qty;
}

class CartManager extends ChangeNotifier {
  CartManager._();
  static final CartManager instance = CartManager._();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.qty);
  bool get isEmpty => _items.isEmpty;

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);
  double get delivery => _items.isEmpty ? 0 : 60.0;
  double get total => subtotal + delivery;

  void addItem({
    required Product product,
    required String size,
    required String grind,
    int qty = 1,
  }) {
    final key = '${product.id}_${size}_$grind';
    final existingIndex = _items.indexWhere((item) => item.key == key);

    if (existingIndex >= 0) {
      _items[existingIndex].qty += qty;
    } else {
      _items.add(CartItem(
        product: product,
        size: size,
        grind: grind,
        qty: qty,
      ));
    }
    notifyListeners();
  }

  void updateQty(int index, int newQty) {
    if (index < 0 || index >= _items.length) return;
    if (newQty <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].qty = newQty;
    }
    notifyListeners();
  }

  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  String get itemSummary => _items
      .map((i) =>
          '• ${i.product.name} (${i.size}, ${i.grind}) x${i.qty} - ₹${i.totalPrice.toStringAsFixed(0)}')
      .join('\n');
}
