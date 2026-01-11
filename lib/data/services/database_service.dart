import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/list_model.dart';
import '../models/item_model.dart';
import '../models/history_model.dart';

class DatabaseService {
  static DatabaseService? _instance;
  static Isar? _isar;

  DatabaseService._();

  static DatabaseService get instance {
    _instance ??= DatabaseService._();
    return _instance!;
  }

  Future<Isar> get database async {
    if (_isar != null) return _isar!;
    _isar = await _initDatabase();
    return _isar!;
  }

  Future<Isar> _initDatabase() async {
    final dir = await getApplicationDocumentsDirectory();
    return await Isar.open(
      [ListModelSchema, ItemModelSchema, HistoryModelSchema],
      directory: dir.path,
    );
  }

  Future<void> close() async {
    await _isar?.close();
    _isar = null;
  }
}
