import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task_manager_app/widgets/custom_app_bar.dart';
import '../controllers/task_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/task_card.dart';
import 'task_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final AddTaskController taskController = Get.find<AddTaskController>();
  final TextEditingController searchController = TextEditingController();
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  @override
  void initState() {
    super.initState();

    searchController.addListener(() {
      taskController.setSearchQuery(searchController.text);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: CustomAppBar(title: "Search Tasks"),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextfield(
              controller: searchController,
              data: "Search by title ",
              onChanged: (value) {
                taskController.setSearchQuery(value);
              },
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Obx(() {
                final results = taskController.filteredTasks;

                if (results.isEmpty) {
                  return Center(
                    child: Text(
                      "No matching tasks found",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final task = results[index];
                    return GestureDetector(
                      onTap: () {
                        Get.to(
                          () => const TaskDetailsScreen(),
                          arguments: {"id": task.id},
                        );
                      },
                      child: TaskCard(
                        isCompleted: task.isCompleted,
                        category: task.category,
                        title: task.title,
                        time: dateFormat.format(
                          DateTime.parse(task.dueDate.toString()),
                        ),
                        description: task.description,
                        icon: Icons.task_alt,
                        iconColor: task.priority == "High"
                            ? Colors.red
                            : task.priority == "Medium"
                            ? Colors.orange
                            : Colors.green,
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
