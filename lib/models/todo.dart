class Todo {
  final int id;
  String title;
  String category;
  bool isDone;

  Todo({
    required this.id,
    required this.title,
    required this.category,
    this.isDone = false,
  });
}