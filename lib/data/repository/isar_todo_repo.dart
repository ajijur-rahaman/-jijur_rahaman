import 'package:app_calculator/data/model/isar_todo.dart';
import 'package:app_calculator/domin/models/todo.dart';
import 'package:app_calculator/domin/repository/todo_repo.dart';
import 'package:isar/isar.dart';

class IsarTodoRepo implements Todorepo {
  //database
  final Isar db;

  IsarTodoRepo(this.db);
  //get todos
  @override
  Future<List<Todo>> getTodos() async {
    //fetch from db
    final todos = await db.todoIsars.where().findAll();
    //return as a list of todos
    return todos.map((todoIsar) => todoIsar.toDomain()).toList();
  }

  //add todo
  @override
  Future<void> addTodo(Todo newTodo) async {
    //convert todo into Isar todo
    final todoIsar = TodoIsar.fromDomain(newTodo);
    //so that we can store in isar db
    return db.writeTxn(() => db.todoIsars.put(todoIsar));
  }

  //update todo
  @override
  Future<void> updateTodo(Todo todo) {
    //convert todo into Isar todo
    final todoIsar = TodoIsar.fromDomain(todo);
    //so that we can store in isar db
    return db.writeTxn(() => db.todoIsars.put(todoIsar));
  }

  //delete todo
  @override
  Future<void> deleteTodo(Todo todo) async {
    await db.writeTxn(() => db.todoIsars.delete(todo.id));
  }
}
