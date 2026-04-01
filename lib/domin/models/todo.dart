/* TO DO MODEL

This is what a todo object is.

---------------------------------------------------------------

It has three properties:

- id
-text
-isCompleted
---------------------------------------------------------------
Methods

-toggleCompletion on/off

*/
class Todo {
  final int id;
  final String text;
  final bool isCompleted;
  Todo({required this.text, this.isCompleted = false, required this.id});
  Todo toggleCompletion() {
    return Todo(text: text, id: id,isCompleted: !isCompleted);
  }
}