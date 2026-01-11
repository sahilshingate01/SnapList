import 'package:isar/isar.dart';

part 'history_model.g.dart';

@collection
class HistoryModel {
  Id id = Isar.autoIncrement;
  
  late String action;
  late String itemTitle;
  String? listTitle;
  late DateTime timestamp;
}
