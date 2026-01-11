import 'package:isar/isar.dart';

part 'list_model.g.dart';

@collection
class ListModel {
  Id id = Isar.autoIncrement;
  
  late String title;
  late String iconName;
  late String colorHex;
  late DateTime createdAt;
  late DateTime updatedAt;
}
