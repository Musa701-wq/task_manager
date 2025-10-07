// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task_manager_app/screens/push_notificaton_screen.dart';

import 'package:task_manager_app/screens/task_details_screen.dart';

import 'package:task_manager_app/widgets/task_card.dart';
import '../controllers/task_controller.dart';
import '../controllers/animation_controller.dart';
import '../controllers/theme_controller.dart';
import '../services/local_notification_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ThemeController themeController = Get.find<ThemeController>();
  final AddTaskController taskController = Get.put(AddTaskController());
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  final CustomAnimationController animationController = Get.put(
    CustomAnimationController(),
  );
  bool showSearchBar = false;
  RxString selectedChip = "All".obs;

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Personal Task Manager",
          style: Theme.of(context).textTheme.displayLarge,
        ),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Theme.of(context).textTheme.displayLarge!.color,
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              onPressed: () {
                themeController.changeTheme(!themeController.isDarkMode.value);
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Get.to(() => const NotificationScreen());
            },
          ),

          Obx(
            () => IconButton(
              icon: taskController.filterPriority.value == "All"
                  ? Icon(Icons.filter_list)
                  : Text(
                      selectedChip.value,
                      style: TextStyle(
                        color: Theme.of(context).textTheme.displayLarge!.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Theme.of(context).primaryColor,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (_) {
                    return Obx(() {
                      String selectedPriority =
                          taskController.filterPriority.value;
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Filter Tasks",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(
                                  context,
                                ).textTheme.displayLarge!.color,
                              ),
                            ),
                            const SizedBox(height: 16),
                            RadioListTile<String>(
                              activeColor: Colors.white,
                              title: Text(
                                "All",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displayLarge!.color,
                                ),
                              ),
                              value: "All",
                              groupValue: selectedPriority,
                              onChanged: (val) {
                                taskController.setFilter(val!);
                                selectedChip.value = val;
                                Get.back();
                              },
                            ),
                            RadioListTile<String>(
                              activeColor: Colors.white,
                              title: Text(
                                "Low",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displayLarge!.color,
                                ),
                              ),
                              value: "Low",
                              groupValue: selectedPriority,
                              onChanged: (val) {
                                taskController.setFilter(val!);
                                selectedChip.value = val;
                                Get.back();
                              },
                            ),
                            RadioListTile<String>(
                              activeColor: Colors.white,
                              title: Text(
                                "Medium",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displayLarge!.color,
                                ),
                              ),
                              value: "Medium",
                              groupValue: selectedPriority,
                              onChanged: (val) {
                                taskController.setFilter(val!);
                                selectedChip.value = val;
                                Get.back();
                              },
                            ),
                            RadioListTile<String>(
                              activeColor: Colors.white,
                              title: Text(
                                "High",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.displayLarge!.color,
                                ),
                              ),
                              value: "High",
                              groupValue: selectedPriority,
                              onChanged: (val) {
                                taskController.setFilter(val!);
                                selectedChip.value = val;
                                Get.back();
                              },
                            ),
                          ],
                        ),
                      );
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: screenHeight * 0.15,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,

              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Welcome Back !",
                      style: Theme.of(
                        context,
                      ).textTheme.displayLarge?.copyWith(fontSize: 22),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(
                  () => Text(
                    "${taskController.pendingCount}  Tasks are pending",
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: 13,
                      color: Theme.of(
                        context,
                      ).textTheme.displayLarge!.color!.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Obx(
              () => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        taskController.setFilter("All");
                        selectedChip.value = "All";
                        NotificationService.showNotification(
                          id: 0,
                          title: "Task Manager",
                          body: "All Tasks are shown",
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.displayLarge!.color,
                        // ignore: unrelated_type_equality_checks
                        backgroundColor: selectedChip == "All"
                            ? Theme.of(context).primaryColor.withOpacity(0.7)
                            : Theme.of(context).textTheme.displayMedium!.color!
                                  .withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("All"),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        taskController.setFilter("Today");
                        selectedChip.value = "Today";
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.displayLarge!.color,
                        // ignore: unrelated_type_equality_checks
                        backgroundColor: selectedChip == "Today"
                            ? Theme.of(context).primaryColor.withOpacity(0.7)
                            : Theme.of(context).textTheme.displayMedium!.color!
                                  .withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("Today"),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        taskController.setFilter("Tomorrow");
                        selectedChip.value = "Tomorrow";
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.displayLarge!.color,
                        // ignore: unrelated_type_equality_checks
                        backgroundColor: selectedChip == "Tomorrow"
                            ? Theme.of(context).primaryColor.withOpacity(0.7)
                            : Theme.of(context).textTheme.displayMedium!.color!
                                  .withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("Tomorrow"),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        taskController.setFilter("This Week");
                        selectedChip.value = "This Week";
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.displayLarge!.color,
                        // ignore: unrelated_type_equality_checks
                        backgroundColor: selectedChip == "This Week"
                            ? Theme.of(context).primaryColor.withOpacity(0.7)
                            : Theme.of(context).textTheme.displayMedium!.color!
                                  .withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("This Week"),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        taskController.setFilter("This Month");
                        selectedChip.value = "This Month";
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.displayLarge!.color,
                        // ignore: unrelated_type_equality_checks
                        backgroundColor: selectedChip == "This Month"
                            ? Theme.of(context).primaryColor.withOpacity(0.7)
                            : Theme.of(context).textTheme.displayMedium!.color!
                                  .withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("This Month"),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 3),
          Divider(color: Theme.of(context).dividerColor),
          const SizedBox(height: 3),
          Expanded(
            child: Obx(() {
              if (taskController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final filtered = taskController.filteredTasks;
              if (filtered.isEmpty) {
                return const Center(child: Text("No task found"));
              }
              return RefreshIndicator(
                onRefresh: () async {
                  selectedChip.value = "All";
                  taskController.setFilter("All");
                  await taskController.loadTasks();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final task = filtered[index];
                    return Dismissible(
                      key: Key(task.id.toString()),
                      background: Container(
                        padding: const EdgeInsets.only(left: 20),
                        alignment: Alignment.centerLeft,
                        color: Colors.green,
                        child: const Icon(Icons.check, color: Colors.white),
                      ),
                      secondaryBackground: Container(
                        padding: const EdgeInsets.only(right: 20),
                        alignment: Alignment.centerRight,
                        color: Colors.red,
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      confirmDismiss: (direction) async {
                        if (direction == DismissDirection.startToEnd) {
                          await taskController.markTaskAsCompleted(
                            task.id!,
                            true,
                          );
                          await taskController.loadTasks();
                          Get.snackbar("Completed", "Task mark as completed");
                          return false;
                        } else {
                          final bool? confirm = await showDialog(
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
                                  onPressed: () {
                                    () => Navigator.pop(ctx, true);
                                  },
                                  child: const Text("Yes"),
                                ),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            await taskController.deleteTask(task.id!);
                            Get.snackbar(
                              "Deleted",
                              "Task deleted successfully",
                            );
                            return true;
                          }
                          return false;
                        }
                      },
                      child: TaskCard(
                        isCompleted: task.isCompleted,
                        title: task.title,
                        category: task.category,
                        time: dateFormat.format(
                          DateTime.parse(task.dueDate.toString()),
                        ),
                        onTap: () {
                          Get.to(
                            () => const TaskDetailsScreen(),
                            arguments: {"id": task.id},
                          );
                        },

                        description: task.description,
                        icon: Icons.task,
                        iconColor: task.priority == "High"
                            ? Colors.red
                            : task.priority == "Medium"
                            ? Colors.orange
                            : Colors.green,
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
