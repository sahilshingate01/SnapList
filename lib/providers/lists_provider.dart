import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../data/models/list_model.dart';
import '../data/repositories/list_repository.dart';
import 'database_providers.dart';

// Stream provider for all lists
final allListsProvider = StreamProvider<List<ListModel>>((ref) {
  final repository = ref.watch(listRepositoryProvider);
  return repository.watchAllLists();
});

// Provider for list statistics
final listStatsProvider = FutureProvider.family<Map<String, dynamic>, Id>((ref, listId) async {
  final repository = ref.watch(listRepositoryProvider);
  return await repository.getListStats(listId);
});

// List actions
final listActionsProvider = Provider<ListActions>((ref) {
  final repository = ref.watch(listRepositoryProvider);
  return ListActions(repository);
});

class ListActions {
  final ListRepository _repository;

  ListActions(this._repository);

  Future<Id> createList({
    required String title,
    required String iconName,
    required String colorHex,
  }) async {
    final list = ListModel()
      ..title = title
      ..iconName = iconName
      ..colorHex = colorHex
      ..createdAt = DateTime.now()
      ..updatedAt = DateTime.now();
    
    return await _repository.createList(list);
  }

  Future<void> updateList(ListModel list) async {
    await _repository.updateList(list);
  }

  Future<void> deleteList(Id id) async {
    await _repository.deleteList(id);
  }

  Future<List<ListModel>> searchLists(String query) async {
    return await _repository.searchLists(query);
  }
}
