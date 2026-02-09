class Task {
  String title;
  String category;
  DateTime date;
  String description;
  bool isDone;

  Task({
    required this.title,
    required this.category,
    required this.date,
    this.description = '',
    this.isDone = false,
  });
}