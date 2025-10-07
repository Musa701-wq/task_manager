import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_app/controllers/theme_controller.dart';
import 'package:task_manager_app/widgets/custom_app_bar.dart';
import '../controllers/task_controller.dart';
import '../models/task_model.dart';
import 'add_task_screen.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    final int taskId = args["id"];
    final AddTaskController taskController = Get.find<AddTaskController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: CustomAppBar(title: "Task Details"),
      body: FutureBuilder<TaskModel?>(
        future: taskController.getTask(taskId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No Task Found"));
          }

          final task = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: Theme.of(
                                context,
                              ).textTheme.displayLarge!.color,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 10),

                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 16,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displayLarge!.color,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  task.dueDate != null
                                      ? "${task.dueDate!.day}-${task.dueDate!.month}-${task.dueDate!.year}"
                                      : "No Due Date",
                                  // ignore: unrelated_type_equality_checks
                                  style: themeController.isDarkMode == true
                                      ? Theme.of(
                                          context,
                                        ).textTheme.displayLarge?.copyWith(
                                          fontWeight: FontWeight.normal,
                                        )
                                      : Theme.of(
                                          context,
                                        ).textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.normal,
                                        ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Priority: ${task.priority}",
                              style: TextStyle(
                                color: _priorityColor(task.priority),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Description",
                          // ignore: unrelated_type_equality_checks
                          style: themeController.isDarkMode == true
                              ? Theme.of(context).textTheme.displayLarge
                                    ?.copyWith(fontWeight: FontWeight.bold)
                              : Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          task.description,
                          // ignore: unrelated_type_equality_checks
                          style: themeController.isDarkMode == true
                              ? Theme.of(
                                  context,
                                ).textTheme.displayLarge?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 16,
                                )
                              : Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 16,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displaySmall!.color,
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 460),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Get.to(
                          () => const AddTaskScreen(),
                          arguments: {"task": task},
                        );
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text("Edit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: Theme.of(context).primaryColor,
                            title: Text(
                              "Delete Task",
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).textTheme.displayLarge!.color,
                              ),
                            ),
                            content: Text(
                              "Are you sure you want to delete this task?",
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).textTheme.displayLarge!.color,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text(
                                  "No",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () async {
                                  await taskController.deleteTask(task.id!);
                                  Navigator.pop(ctx, true);
                                  Get.back();
                                },
                                child: const Text("Yes"),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.delete),
                      label: const Text("Delete"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Color _priorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case "high":
        return Colors.red;
      case "medium":
        return Colors.orange;
      case "low":
        return Colors.green;
      default:
        return Colors.black;
    }
  }
}
