import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_card_animation_controller.dart';
import '../controllers/theme_controller.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String category;
  final String time;
  final IconData icon;
  final VoidCallback? onTap;
  final Color iconColor;

  final bool isCompleted;

  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.category,
    this.icon = Icons.task_alt,
    this.onTap,
    this.iconColor = Colors.blue,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final TaskCardAnimationController animationController = Get.put(
      TaskCardAnimationController(),
      tag: title,
    );

    Widget cardContent() {
      return Obx(
        () => AnimatedScale(
          scale: animationController.isHovered.value ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            margin: EdgeInsets.only(
              top: animationController.isHovered.value ? 0 : 8,
              bottom: animationController.isHovered.value ? 8 : 0,
              left: 8,
              right: 8,
            ),
            child: Card(
              // ignore: unrelated_type_equality_checks
              color: themeController.isDarkMode != true
                  ? Theme.of(context).cardColor
                  // ignore: deprecated_member_use
                  : Theme.of(context).primaryColor.withOpacity(0.6),
              elevation: animationController.isHovered.value ? 14 : 8,
              // ignore: deprecated_member_use
              shadowColor: Colors.black.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  // ignore: unrelated_type_equality_checks
                  color: themeController.isDarkMode == true
                      // ignore: deprecated_member_use
                      ? Colors.white.withOpacity(0.2)
                      // ignore: deprecated_member_use
                      : Colors.black.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Icon Box
                    Container(
                      width: 50,
                      height: 60,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Theme.of(context).primaryColor.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: category == "Work"
                          ? Icon(Icons.work, color: iconColor, size: 28)
                          : category == "Personal"
                          ? Icon(Icons.person, color: iconColor, size: 28)
                          : category == "Shopping"
                          ? Icon(
                              Icons.shopping_cart,
                              color: iconColor,
                              size: 28,
                            )
                          : Icon(icon, color: iconColor, size: 28),
                    ),

                    const SizedBox(width: 18),

                    // Task Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  // ignore: unrelated_type_equality_checks
                                  style: themeController.isDarkMode == true
                                      ? Theme.of(
                                          context,
                                        ).textTheme.bodyLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        )
                                      : Theme.of(
                                          context,
                                        ).textTheme.bodyLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                  maxLines: 1,
                                ),
                              ),

                              Icon(
                                isCompleted
                                    ? Icons.check_circle_rounded
                                    : Icons.radio_button_unchecked,
                                color: isCompleted
                                    ? Colors.green
                                    : Colors.orange,
                                size: 22,
                              ),
                            ],
                          ),

                          Divider(
                            color: Theme.of(context).dividerColor,
                            height: 8,
                            endIndent: 10,
                          ),
                          const SizedBox(height: 8),

                          Text(
                            description,
                            // ignore: unrelated_type_equality_checks
                            style: themeController.isDarkMode == true
                                ? Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.normal)
                                : Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.copyWith(
                                    fontSize:
                                        animationController.isHovered.value ==
                                            true
                                        ? 16
                                        : 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black87,
                                  ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 60,
              height: 60,
              margin: const EdgeInsets.symmetric(vertical: 5),
              alignment: Alignment.center,
              child: Text(
                time,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  // ignore: unrelated_type_equality_checks
                  color: themeController.isDarkMode == true
                      ? Theme.of(context).textTheme.displayLarge!.color
                      : Colors.black87,
                ),
              ),
            ),
            Container(
              width: 2,
              height: 20,
              color: Theme.of(context).dividerColor,
            ),
          ],
        ),

        Expanded(
          child: MouseRegion(
            onEnter: (_) => animationController.setHover(true),
            onExit: (_) => animationController.setHover(false),
            child: GestureDetector(
              onTap: onTap,
              onTapDown: (_) => animationController.setHover(true),
              onTapUp: (_) => animationController.setHover(false),
              onTapCancel: () => animationController.setHover(false),
              child: cardContent(),
            ),
          ),
        ),
      ],
    );
  }
}
