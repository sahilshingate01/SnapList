import 'package:isar/isar.dart';

part 'item_model.g.dart';

@collection
class ItemModel {
  Id id = Isar.autoIncrement;
  
  late int listId;
  late String title;
  late String notes;
  late int quantity;
  late bool isCompleted;
  DateTime? completedAt;
  late DateTime createdAt;
  late DateTime updatedAt;
}
