import 'package:isar/isar.dart';
import '../models/history_model.dart';
import '../services/database_service.dart';

class HistoryRepository {
  final DatabaseService _dbService = DatabaseService.instance;

  Future<Isar> get _db => _dbService.database;

  // Watch recent history
  Stream<List<HistoryModel>> watchRecentHistory({int limit = 20}) async* {
    final db = await _db;
    yield* db.historyModels
        .where()
        .sortByTimestampDesc()
        .limit(limit)
        .watch(fireImmediately: true);
  }

  // Get recent history
  Future<List<HistoryModel>> getRecentHistory({int limit = 20}) async {
    final db = await _db;
    return await db.historyModels
        .where()
        .sortByTimestampDesc()
        .limit(limit)
        .findAll();
  }

  // Add history entry
  Future<Id> addHistory({
    required String action,
    required String itemTitle,
    String? listTitle,
  }) async {
    final db = await _db;
    final history = HistoryModel()
      ..action = action
      ..itemTitle = itemTitle
      ..listTitle = listTitle
      ..timestamp = DateTime.now();

    return await db.writeTxn(() async {
      return await db.historyModels.put(history);
    });
  }

  // Clear all history
  Future<void> clearHistory() async {
    final db = await _db;
    await db.writeTxn(() async {
      await db.historyModels.clear();
    });
  }

  // Delete old history (keep only recent N entries)
  Future<void> pruneHistory({int keepRecent = 100}) async {
    final db = await _db;
    final allHistory = await db.historyModels.where().sortByTimestampDesc().findAll();
    
    if (allHistory.length > keepRecent) {
      final toDelete = allHistory.skip(keepRecent).map((e) => e.id).toList();
      await db.writeTxn(() async {
        await db.historyModels.deleteAll(toDelete);
      });
    }
  }
}
