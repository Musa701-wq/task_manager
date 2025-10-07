import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_app/screens/profile_screen.dart';

import '../controllers/nav_bar_controller.dart';
import '../screens/add_task_screen.dart';
import '../screens/home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/statistical_screen.dart';

class NavBarScreen extends StatelessWidget {
  const NavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavBarController navController = Get.put(NavBarController());

    final List<Widget> screens = [
      const HomeScreen(),
      const SearchScreen(),
      const StatisticalScreen(),
      const ProfileScreen(),
    ];

    return Obx(
      () => Scaffold(
        body: screens[navController.selectedIndex.value],

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => const AddTaskScreen());
          },
          backgroundColor: Theme.of(context).primaryColor,
          foregroundColor: Theme.of(context).textTheme.displayLarge!.color,
          shape: CircleBorder(
            side: BorderSide(
              color: Theme.of(context).textTheme.displayLarge!.color!,
              width: 3,
            ),
          ),
          child: const Icon(Icons.add, size: 30),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

        bottomNavigationBar: BottomAppBar(
          color: Theme.of(context).primaryColor,
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: SizedBox(
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  context,
                  icon: Icons.home,
                  label: "Home",
                  index: 0,
                  navController: navController,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.search,
                  label: "Search",
                  index: 1,
                  navController: navController,
                ),
                const SizedBox(width: 40), // FAB space
                _buildNavItem(
                  context,
                  icon: Icons.bar_chart,
                  label: "Statistics",
                  index: 2,
                  navController: navController,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.person,
                  label: "Profile",
                  index: 3,
                  navController: navController,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
    required NavBarController navController,
  }) {
    final isSelected = navController.selectedIndex.value == index;

    return InkWell(
      onTap: () => navController.changeTab(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 26,
            color: isSelected
                ? Theme.of(context).textTheme.displayLarge!.color
                : Theme.of(
                    context,
                  ).textTheme.displayLarge!.color?.withAlpha(150),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected
                  ? Theme.of(context).textTheme.displayLarge!.color
                  : Theme.of(
                      context,
                    ).textTheme.displayLarge!.color?.withAlpha(150),
            ),
          ),
        ],
      ),
    );
  }
}
