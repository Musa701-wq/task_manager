import 'package:get/get.dart';
import 'package:task_manager_app/models/task_model.dart';
import '../services/database_services.dart';

class AddTaskController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  var tasks = <TaskModel>[].obs;
  var isLoading = true.obs;
  var selectedDate = DateTime.now().obs;
  var priority = "Medium".obs;
  var filterPriority = "All".obs;
  var searchQuery = "".obs;
  var prio = "".obs;
  var category = "Work".obs;

  Future<void> loadTasks() async {
    isLoading.value = true;
    final db = await DatabaseServices().database;
    final result = await db.query("tasks", orderBy: "id DESC");
    tasks.value = result.map((e) => TaskModel.fromMap(e)).toList();
    tasks.sort((a, b) {
      if (a.dueDate == null && b.dueDate == null) return 0;
      if (a.dueDate == null) return 1;
      if (b.dueDate == null) return -1;
      return a.dueDate!.compareTo(b.dueDate!);
    });
    tasks.refresh();
    isLoading.value = false;
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  int get totalcount => tasks.length;

  int get completedCount => tasks.where((t) => t.isCompleted == true).length;

  int get highPriorityCount =>
      tasks.where((t) => t.priority.toLowerCase() == "high").length;

  int get pendingCount => tasks.where((t) => t.isCompleted == false).length;

  int get mediumPriorityCount =>
      tasks.where((t) => t.priority.toLowerCase() == "medium").length;

  int get lowPriorityCount =>
      tasks.where((t) => t.priority.toLowerCase() == "low").length;

  Future<void> saveTask(TaskModel task) async {
    final db = await DatabaseServices().database;
    await db.insert("tasks", task.toMap());
    loadTasks();
  }

  Future<TaskModel?> getTask(int id) async {
    final db = await DatabaseServices().database;
    final result = await db.query("tasks", where: "id=?", whereArgs: [id]);

    if (result.isNotEmpty) {
      return TaskModel.fromMap(result.first);
    }
    return null;
  }

  List<TaskModel> get lowtasks {
    return tasks.where((t) => t.priority.toLowerCase() == "low").toList();
  }

  List<TaskModel> get mediumtasks {
    return tasks.where((t) => t.priority.toLowerCase() == "medium").toList();
  }

  List<TaskModel> get hightasks {
    return tasks.where((t) => t.priority.toLowerCase() == "high").toList();
  }

  List<TaskModel> get filteredTasks {
    final query = searchQuery.value.toLowerCase();

    return tasks.where((task) {
      final matchesSearch =
          query.isEmpty || task.title.toLowerCase().contains(query);

      bool matchesFilter = false;

      if (filterPriority.value == "All") {
        matchesFilter = true;
      } else if (filterPriority.value == "Today") {
        matchesFilter = task.dueDate != null && isToday(task.dueDate!);
      } else if (filterPriority.value == "Tomorrow") {
        matchesFilter = task.dueDate != null && isTomorrow(task.dueDate!);
      } else if (filterPriority.value == "This Week") {
        if (task.dueDate != null) {
          final now = DateTime.now();
          final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
          final endOfWeek = startOfWeek.add(const Duration(days: 6));
          matchesFilter =
              task.dueDate!.isAfter(
                startOfWeek.subtract(const Duration(days: 1)),
              ) &&
              task.dueDate!.isBefore(endOfWeek.add(const Duration(days: 1)));
        }
      } else if (filterPriority.value == "This Month") {
        if (task.dueDate != null) {
          final now = DateTime.now();
          matchesFilter =
              task.dueDate!.year == now.year &&
              task.dueDate!.month == now.month;
        }
      } else if (filterPriority.value == "Completed") {
        matchesFilter = task.isCompleted;
      } else {
        matchesFilter =
            task.priority.toLowerCase() == filterPriority.value.toLowerCase();
      }

      return matchesSearch && matchesFilter;
    }).toList();
  }

  void setFilter(String priority) {
    filterPriority.value = priority;
  }

  Future<void> markTaskAsCompleted(int id, bool isCompleted) async {
    final db = await DatabaseServices().database;
    await db.update(
      "tasks",
      {"isCompleted": isCompleted ? 1 : 0},
      where: "id=?",
      whereArgs: [id],
    );
    loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    final db = await DatabaseServices().database;
    await db.update(
      "tasks",
      task.toMap(),
      where: "id = ?",
      whereArgs: [task.id],
    );
    loadTasks();
  }

  Future<void> deleteTask(int id) async {
    final db = await DatabaseServices().database;
    await db.delete("tasks", where: "id=?", whereArgs: [id]);
    loadTasks();
  }

  void setSelectedDate(DateTime date) {
    selectedDate.value = date;
  }

  void setPriority(String value) {
    priority.value = value;
  }

  void setPrio(String value) {
    prio.value = value;
  }

  /* bool isToday(DateTime date) {
    final now = DateTime.now();
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }*/

  bool isTomorrow(DateTime date) {
    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));
    return tomorrow.year == date.year &&
        tomorrow.month == date.month &&
        tomorrow.day == date.day;
  }

  List<TaskModel> get upcomingTasks {
    final now = DateTime.now();
    return tasks
        .where(
          (t) =>
              t.dueDate != null &&
              t.dueDate!.isAfter(now.add(const Duration(days: 1))),
        )
        .toList();
  }

  List<TaskModel> get todayTasks {
    return tasks
        .where((t) => t.dueDate != null && isToday(t.dueDate!))
        .toList();
  }

  List<TaskModel> get tomorrowTasks {
    return tasks
        .where((t) => t.dueDate != null && isTomorrow(t.dueDate!))
        .toList();
  }
}
