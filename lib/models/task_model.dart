class TaskModel {
  int? id;
  String title;
  String description;
  DateTime? dueDate;
  bool isCompleted;
  DateTime? createdAt;
  String priority;
  String category;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    this.dueDate,
    this.isCompleted = false,
    this.createdAt,
    this.priority = "Low",
    this.category = "General",
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate?.toIso8601String(),
      'isCompleted': isCompleted ? 1 : 0,
      'createdAt': createdAt?.toIso8601String(),
      'priority': priority,
      "category": category,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'] ?? "",
      description: map['description'] ?? "",
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
      isCompleted: map['isCompleted'] == 1,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : null,
      priority: map['priority'] ?? "Low",
      category: map['category'] ?? "General",
    );
  }
}
