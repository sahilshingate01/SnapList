import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/history_model.dart';
import '../data/repositories/history_repository.dart';
import 'database_providers.dart';

// Stream provider for recent history
final recentHistoryProvider = StreamProvider<List<HistoryModel>>((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return repository.watchRecentHistory();
});

// History actions
final historyActionsProvider = Provider<HistoryActions>((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return HistoryActions(repository);
});

class HistoryActions {
  final HistoryRepository _repository;

  HistoryActions(this._repository);

  Future<void> addHistory({
    required String action,
    required String itemTitle,
    String? listTitle,
  }) async {
    await _repository.addHistory(
      action: action,
      itemTitle: itemTitle,
      listTitle: listTitle,
    );
  }

  Future<void> clearHistory() async {
    await _repository.clearHistory();
  }

  Future<void> pruneHistory() async {
    await _repository.pruneHistory();
  }
}
