import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_app/widgets/custom_app_bar.dart';
import '../controllers/task_controller.dart';
import '../controllers/theme_controller.dart';

class StatisticalScreen extends StatelessWidget {
  const StatisticalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddTaskController taskController = Get.find<AddTaskController>();
    final ThemeController themeController = Get.find<ThemeController>();
    return Scaffold(
      appBar: CustomAppBar(title: "Statistics"),

      body: Obx(() {
        final total = taskController.totalcount.toDouble();
        final completed = taskController.completedCount.toDouble();
        final pending = taskController.pendingCount.toDouble();
        final highPriority = taskController.highPriorityCount.toDouble();
        final mediumPriority = taskController.mediumPriorityCount.toDouble();
        final lowPriority = taskController.lowPriorityCount.toDouble();

        if (total == 0) {
          return const Center(child: Text("No data available"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 300,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 50,
                    sections: [
                      PieChartSectionData(
                        value: completed,
                        title: "Completed\n$completed",
                        color: Colors.green,
                        radius: 100,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: pending,
                        title: "Pending\n$pending",
                        color: Colors.blueGrey,
                        radius: 100,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: lowPriority,
                        title: "Low\n$lowPriority",
                        color: Colors.grey,
                        radius: 100,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: mediumPriority,
                        title: "Medium\n$mediumPriority",
                        color: Colors.amber,
                        radius: 100,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: highPriority,
                        title: "High\n$highPriority",
                        color: Colors.redAccent,
                        radius: 100,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Divider(color: Theme.of(context).primaryColor),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DataTable(
                    border: TableBorder.all(
                      color: Theme.of(context).primaryColor,
                      width: 1,
                    ),
                    headingRowHeight: 45,
                    dataRowMinHeight: 30,
                    dataRowMaxHeight: 40,

                    headingRowColor: WidgetStateColor.resolveWith(
                      (states) => Theme.of(context).primaryColor,
                    ),

                    columns: [
                      DataColumn(
                        label: Text(
                          "Category",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Theme.of(
                              context,
                            ).textTheme.displayLarge!.color!,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Count",

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(
                              context,
                            ).textTheme.displayLarge!.color!,
                          ),
                        ),
                      ),
                    ],
                    rows: [
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "Total Tasks",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              total.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "Completed",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              completed.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "Pending",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              pending.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "High Priority",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              highPriority.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "Medium Priority",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              mediumPriority.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      DataRow(
                        color: WidgetStateProperty.all(
                          // ignore: unrelated_type_equality_checks
                          themeController.isDarkMode == true
                              ? Colors.grey
                              : Colors.transparent,
                        ),
                        cells: [
                          DataCell(
                            Text(
                              "Low Priority",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataCell(
                            Text(
                              lowPriority.toInt().toString(),
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
