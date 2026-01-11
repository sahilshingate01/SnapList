import 'package:isar/isar.dart';
import '../models/item_model.dart';
import '../services/database_service.dart';

class ItemRepository {
  final DatabaseService _dbService = DatabaseService.instance;

  Future<Isar> get _db => _dbService.database;

  // Watch items for a specific list
  Stream<List<ItemModel>> watchListItems(Id listId) async* {
    final db = await _db;
    yield* db.itemModels
        .filter()
        .listIdEqualTo(listId)
        .sortByCreatedAt()
        .watch(fireImmediately: true);
  }

  // Get all items for a list
  Future<List<ItemModel>> getListItems(Id listId) async {
    final db = await _db;
    return await db.itemModels.filter().listIdEqualTo(listId).sortByCreatedAt().findAll();
  }

  // Get single item
  Future<ItemModel?> getItem(Id id) async {
    final db = await _db;
    return await db.itemModels.get(id);
  }

  // Create item
  Future<Id> createItem(ItemModel item) async {
    final db = await _db;
    item.createdAt = DateTime.now();
    item.updatedAt = DateTime.now();
    return await db.writeTxn(() async {
      return await db.itemModels.put(item);
    });
  }

  // Bulk create items
  Future<void> createItems(List<ItemModel> items) async {
    final db = await _db;
    final now = DateTime.now();
    for (var item in items) {
      item.createdAt = now;
      item.updatedAt = now;
    }
    await db.writeTxn(() async {
      await db.itemModels.putAll(items);
    });
  }

  // Update item
  Future<void> updateItem(ItemModel item) async {
    final db = await _db;
    item.updatedAt = DateTime.now();
    await db.writeTxn(() async {
      await db.itemModels.put(item);
    });
  }

  // Toggle item completion
  Future<void> toggleItemCompletion(Id id) async {
    final db = await _db;
    final item = await getItem(id);
    if (item != null) {
      item.isCompleted = !item.isCompleted;
      item.updatedAt = DateTime.now();
      if (item.isCompleted) {
        item.completedAt = DateTime.now();
      } else {
        item.completedAt = null;
      }
      await db.writeTxn(() async {
        await db.itemModels.put(item);
      });
    }
  }

  // Delete item
  Future<void> deleteItem(Id id) async {
    final db = await _db;
    await db.writeTxn(() async {
      await db.itemModels.delete(id);
    });
  }

  // Delete all completed items in a list
  Future<void> deleteCompletedItems(Id listId) async {
    final db = await _db;
    await db.writeTxn(() async {
      final completedItems = await db.itemModels
          .filter()
          .listIdEqualTo(listId)
          .isCompletedEqualTo(true)
          .findAll();
      await db.itemModels.deleteAll(completedItems.map((e) => e.id).toList());
    });
  }

  // Search items
  Future<List<ItemModel>> searchItems(String query) async {
    final db = await _db;
    return await db.itemModels
        .filter()
        .titleContains(query, caseSensitive: false)
        .findAll();
  }
}
