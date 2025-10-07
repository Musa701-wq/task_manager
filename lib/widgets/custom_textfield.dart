import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_app/controllers/theme_controller.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String data;
  final VoidCallback? duedate;
  final ValueChanged<String>? onChanged;
  final IconButton? iconButton;
  final FocusNode? focusNode;

  const CustomTextfield({
    super.key,
    required this.controller,
    required this.data,
    this.duedate,
    this.onChanged,
    this.iconButton,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: controller,
        readOnly: duedate != null,
        onChanged: onChanged,
        focusNode: focusNode,
        onTap: duedate,
        style: TextStyle(
          // ignore: unrelated_type_equality_checks
          color: themeController.isDarkMode == true
              ? Theme.of(context).textTheme.displayMedium!.color
              : Colors.grey,
        ),
        decoration: InputDecoration(
          labelText: data,
          labelStyle: TextStyle(
            // ignore: unrelated_type_equality_checks
            color: themeController.isDarkMode == true
                ? Theme.of(context).textTheme.displayMedium!.color
                : Colors.grey,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey, width: 3),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            borderSide: BorderSide(
              // ignore: unrelated_type_equality_checks
              color: themeController.isDarkMode == true
                  ? Colors.white
                  : Theme.of(context).primaryColor,
              width: 2,
            ),
          ),
          suffixIcon: data == "Due Date"
              ? IconButton(
                  icon: Icon(
                    Icons.calendar_today,
                    // ignore: unrelated_type_equality_checks
                    color: themeController.isDarkMode == true
                        ? Theme.of(context).primaryColor
                        : Colors.grey,
                  ),
                  onPressed: duedate,
                )
              : iconButton,
        ),
      ),
    );
  }
}
