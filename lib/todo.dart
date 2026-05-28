class Todo {
  int id;
  String title;
  DateTime time;
  // khởi tạo
  Todo({required this.id, required this.title, required this.time});
  // convert -> string
String toFileString() {
    return "$id|$title|${time.toIso8601String()}";
  }

  static Todo fromString(String line) {
    final parts = line.split("|");
    // Nếu dữ liệu cũ chưa có ID thì tự tạo ngẫu nhiên, ngược lại thì parse ra int
    if (parts.length < 3) {
      return Todo(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: parts[0],
        time: DateTime.parse(parts[1]),
      );
    }
    return Todo(
      id: int.parse(parts[0]),
      title: parts[1],
      time: DateTime.parse(parts[2]),
    );
  }
}
