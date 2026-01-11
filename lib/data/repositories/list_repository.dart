import 'package:isar/isar.dart';
import '../models/list_model.dart';
import '../models/item_model.dart';
import '../services/database_service.dart';

class ListRepository {
  final DatabaseService _dbService = DatabaseService.instance;

  Future<Isar> get _db => _dbService.database;

  // Get all lists
  Stream<List<ListModel>> watchAllLists() async* {
    final db = await _db;
    yield* db.listModels.where().sortByCreatedAtDesc().watch(fireImmediately: true);
  }

  Future<List<ListModel>> getAllLists() async {
    final db = await _db;
    return await db.listModels.where().sortByCreatedAtDesc().findAll();
  }

  // Get single list
  Future<ListModel?> getList(Id id) async {
    final db = await _db;
    return await db.listModels.get(id);
  }

  // Create list
  Future<Id> createList(ListModel list) async {
    final db = await _db;
    list.createdAt = DateTime.now();
    list.updatedAt = DateTime.now();
    return await db.writeTxn(() async {
      return await db.listModels.put(list);
    });
  }

  // Update list
  Future<void> updateList(ListModel list) async {
    final db = await _db;
    list.updatedAt = DateTime.now();
    await db.writeTxn(() async {
      await db.listModels.put(list);
    });
  }

  // Delete list (and all its items)
  Future<void> deleteList(Id id) async {
    final db = await _db;
    await db.writeTxn(() async {
      // Delete all items in this list first
      final items = await db.itemModels.filter().listIdEqualTo(id).findAll();
      await db.itemModels.deleteAll(items.map((e) => e.id).toList());
      // Delete the list
      await db.listModels.delete(id);
    });
  }

  // Get list statistics
  Future<Map<String, dynamic>> getListStats(Id listId) async {
    final db = await _db;
    final items = await db.itemModels.filter().listIdEqualTo(listId).findAll();
    final totalItems = items.length;
    final completedItems = items.where((item) => item.isCompleted).length;
    final progress = totalItems > 0 ? completedItems / totalItems : 0.0;

    return {
      'totalItems': totalItems,
      'completedItems': completedItems,
      'progress': progress,
    };
  }

  // Search lists
  Future<List<ListModel>> searchLists(String query) async {
    final db = await _db;
    return await db.listModels
        .filter()
        .titleContains(query, caseSensitive: false)
        .findAll();
  }
}
