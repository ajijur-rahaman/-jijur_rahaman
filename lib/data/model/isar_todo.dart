import 'package:app_calculator/domin/models/todo.dart';

import 'package:isar/isar.dart';
part 'isar_todo.g.dart';
@collection
class TodoIsar {
  Id id = Isar.autoIncrement;
  late String text;
  late bool isCompleted;
  //convert isar object -> pure todo object to use in my app
  Todo toDomain() {
    return Todo(text: text, id: id, isCompleted: isCompleted);
  }

  static TodoIsar fromDomain(Todo todo) {
    return TodoIsar()
    ..id=todo.id
    ..text=todo.text
    ..isCompleted=todo.isCompleted
    ;
    
  }
}
