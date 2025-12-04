import 'dart:async';

import '../models/item.dart';

/// Serviço de dados em memória para desenvolvimento local.
class InMemoryService {
  final List<Item> _items = [];
  final StreamController<List<Item>> _controller = StreamController<List<Item>>.broadcast();

  InMemoryService() {
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_items));

  Stream<List<Item>> streamItems() => _controller.stream;

  Future<void> createItem(Item item) async {
    final newItem = Item(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: item.title,
      description: item.description,
    );
    _items.add(newItem);
    _emit();
  }

  Future<void> updateItem(Item item) async {
    final idx = _items.indexWhere((e) => e.id == item.id);
    if (idx != -1) {
      _items[idx] = item;
      _emit();
    }
  }

  Future<void> deleteItem(String id) async {
    _items.removeWhere((e) => e.id == id);
    _emit();
  }

  Future<Item?> getItem(String id) async {
    try {
      return _items.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  void dispose() {
    _controller.close();
  }
}
