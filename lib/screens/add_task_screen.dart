import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:task_manager_app/controllers/task_controller.dart';
import 'package:task_manager_app/controllers/theme_controller.dart';
import 'package:task_manager_app/widgets/custom_button.dart';
import 'package:task_manager_app/widgets/custom_textfield.dart';

import '../models/task_model.dart';

import '../widgets/custom_app_bar.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddTaskController addtaskcontroller = Get.put(AddTaskController());
    final ThemeController themeController = Get.find<ThemeController>();

    final args = Get.arguments as Map<String, dynamic>?;
    final TaskModel? task = args != null ? args["task"] as TaskModel? : null;

    TextEditingController titleController = TextEditingController(
      text: task?.title ?? "",
    );
    TextEditingController descriptionController = TextEditingController(
      text: task?.description ?? "",
    );
    TextEditingController dateController = TextEditingController(
      text: task != null && task.dueDate != null
          ? "${task.dueDate!.day}-${task.dueDate!.month}-${task.dueDate!.year}"
          : "",
    );

    if (task != null) {
      addtaskcontroller.priority.value = task.priority;
      addtaskcontroller.selectedDate.value = task.dueDate!;
    }

    return Scaffold(
      appBar: CustomAppBar(title: task == null ? "Add Task" : "Edit Task"),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              CustomTextfield(data: "Task Title", controller: titleController),
              CustomTextfield(
                data: "Task Description",
                controller: descriptionController,
              ),
              CustomTextfield(
                data: "Due Date",
                controller: dateController,
                duedate: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );

                  if (pickedDate != null) {
                    addtaskcontroller.setSelectedDate(pickedDate);

                    String formattedDate =
                        "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                    dateController.text = formattedDate;
                  }
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    initialValue: addtaskcontroller.priority.value,
                    dropdownColor: Theme.of(context).primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    decoration: InputDecoration(
                      labelText: "Priority",
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        borderSide: BorderSide(
                          // ignore: unrelated_type_equality_checks
                          color: themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.grey,
                          width: 3,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        borderSide: BorderSide(
                          // ignore: unrelated_type_equality_checks
                          color: themeController.isDarkMode == true
                              ? Theme.of(context).textTheme.displayLarge!.color!
                              : Colors.grey,
                          width: 2,
                        ),
                      ),
                    ),
                    items: ["High", "Medium", "Low"]
                        .map(
                          (priority) => DropdownMenuItem(
                            value: priority,
                            child: Text(
                              priority,
                              style: TextStyle(
                                // ignore: unrelated_type_equality_checks
                                color: themeController.isDarkMode == true
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        addtaskcontroller.priority.value = value;
                      }
                    },
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    initialValue: addtaskcontroller.category.value,
                    dropdownColor: Theme.of(context).primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    decoration: InputDecoration(
                      labelText: "Category",
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        borderSide: BorderSide(
                          // ignore: unrelated_type_equality_checks
                          color: themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.grey,
                          width: 3,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        borderSide: BorderSide(
                          // ignore: unrelated_type_equality_checks
                          color: themeController.isDarkMode == true
                              ? Theme.of(context).textTheme.displayLarge!.color!
                              : Colors.grey,
                          width: 2,
                        ),
                      ),
                    ),
                    items: ["Work", "Personal", "Shopping", "Others"]
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(
                              category,
                              style: TextStyle(
                                // ignore: unrelated_type_equality_checks
                                color: themeController.isDarkMode == true
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        addtaskcontroller.category.value = value;
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 250),

              CustomButton(
                onTap: () {
                  if (titleController.text.isEmpty ||
                      descriptionController.text.isEmpty ||
                      dateController.text.isEmpty) {
                    Get.snackbar(
                      "Error",
                      "Please fill all the fields",
                      backgroundColor: Theme.of(context).secondaryHeaderColor,
                      colorText: Colors.grey,
                    );
                    return;
                  }

                  if (task == null) {
                    final newTask = TaskModel(
                      description: descriptionController.text,
                      title: titleController.text,
                      dueDate: addtaskcontroller.selectedDate.value,
                      priority: addtaskcontroller.priority.value,
                      category: addtaskcontroller.category.value,
                      createdAt: DateTime.now(),
                      isCompleted: false,
                    );
                    addtaskcontroller.saveTask(newTask);

                    addtaskcontroller.loadTasks();
                    Get.back();
                  } else {
                    final updatedTask = TaskModel(
                      id: task.id,
                      description: descriptionController.text,
                      title: titleController.text,
                      dueDate: addtaskcontroller.selectedDate.value,
                      priority: addtaskcontroller.priority.value,
                      createdAt: task.createdAt,
                      category: addtaskcontroller.category.value,

                      isCompleted: task.isCompleted,
                    );
                    addtaskcontroller.updateTask(updatedTask);
                  }

                  Get.back();
                  Get.back();
                },
                data: task == null ? "Save" : "Update",
                color: Theme.of(context).primaryColor,
              ),

              CustomButton(
                onTap: () {
                  Get.back();
                },
                data: "Cancel",
                color: Theme.of(context).primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
