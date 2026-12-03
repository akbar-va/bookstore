import 'package:flutter/foundation.dart';
import '../models/book.dart';

/// Manages the shopping cart state across screens.
class CartController extends ChangeNotifier {
  final Map<Book, int> _items = {};

  Map<Book, int> get items => Map.unmodifiable(_items);

  int get totalItemCount =>
      _items.values.fold(0, (sum, quantity) => sum + quantity);

  int get subtotalInr => _items.entries.fold(
        0,
        (sum, entry) => sum + entry.key.priceInr * entry.value,
      );

  int quantityOf(Book book) => _items[book] ?? 0;

  void addBook(Book book) {
    _items[book] = (_items[book] ?? 0) + 1;
    notifyListeners();
  }

  void decrementBook(Book book) {
    final current = _items[book];
    if (current == null) return;
    if (current <= 1) {
      _items.remove(book);
    } else {
      _items[book] = current - 1;
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
