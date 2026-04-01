/*
TO DO REPOSITORY

Here you define what app can do

*/

import 'package:app_calculator/domin/models/todo.dart';


abstract class Todorepo {
  //get list of todos
  Future<List<Todo>> getTodos();
 //add a new todo
  Future<void> addTodo(Todo newTodo);
  //update an existing todo
  Future<void> updateTodo(Todo todo);
  //delete a todo
  Future<void> deleteTodo(Todo todo);


}
/* Notes 
-The repo in the domin layer outlines what operations the app can to do, but 
doesn't worry about the specific implementation details. That' for the data layer

-technology agnostic: independent of any technology or framwork.
 */