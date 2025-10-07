import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text(title, style: Theme.of(context).textTheme.displayLarge),
      foregroundColor: Theme.of(context).textTheme.displayLarge!.color,
      backgroundColor: Theme.of(context).primaryColor,
      elevation: 0,
      actions: [],
    );
  }
}
