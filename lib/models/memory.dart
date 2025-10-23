import 'package:hive/hive.dart';
part 'memory.g.dart'; // This will be generated automatically

@HiveType(typeId: 0)
class Memory extends HiveObject {
  @HiveField(0)
  String? title;

  @HiveField(1)
  String? imagePath;

  @HiveField(2)
  String? note;

  Memory({this.title, this.imagePath, this.note});
}
