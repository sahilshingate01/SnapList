import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/services/database_service.dart';
import '../data/services/preferences_service.dart';
import '../data/repositories/list_repository.dart';
import '../data/repositories/item_repository.dart';
import '../data/repositories/history_repository.dart';

// Database service provider
final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService.instance;
});

// Preferences service provider
final preferencesServiceProvider = Provider<PreferencesService>((ref) {
  return PreferencesService.instance;
});

// Repository providers
final listRepositoryProvider = Provider<ListRepository>((ref) {
  return ListRepository();
});

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  return ItemRepository();
});

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepository();
});
