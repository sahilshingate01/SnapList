import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../data/models/item_model.dart';
import '../data/repositories/item_repository.dart';
import 'database_providers.dart';

// Stream provider for items in a specific list
final listItemsProvider = StreamProvider.family<List<ItemModel>, Id>((ref, listId) {
  final repository = ref.watch(itemRepositoryProvider);
  return repository.watchListItems(listId);
});

// Item actions
final itemActionsProvider = Provider<ItemActions>((ref) {
  final repository = ref.watch(itemRepositoryProvider);
  return ItemActions(repository);
});

class ItemActions {
  final ItemRepository _repository;

  ItemActions(this._repository);

  Future<Id> createItem({
    required Id listId,
    required String title,
    String? notes,
    int? quantity,
  }) async {
    final item = ItemModel()
      ..listId = listId
      ..title = title
      ..notes = notes ?? ''
      ..quantity = quantity ?? 1
      ..isCompleted = false
      ..createdAt = DateTime.now()
      ..updatedAt = DateTime.now();
    
    return await _repository.createItem(item);
  }

  Future<void> createItems({
    required Id listId,
    required List<String> titles,
  }) async {
    final items = titles.map((title) {
      return ItemModel()
        ..listId = listId
        ..title = title
        ..notes = ''
        ..quantity = 1
        ..isCompleted = false;
    }).toList();
    
    await _repository.createItems(items);
  }

  Future<void> updateItem(ItemModel item) async {
    await _repository.updateItem(item);
  }

  Future<void> toggleItemCompletion(Id id) async {
    await _repository.toggleItemCompletion(id);
  }

  Future<void> deleteItem(Id id) async {
    await _repository.deleteItem(id);
  }

  Future<void> deleteCompletedItems(Id listId) async {
    await _repository.deleteCompletedItems(listId);
  }

  Future<List<ItemModel>> searchItems(String query) async {
    return await _repository.searchItems(query);
  }
}
