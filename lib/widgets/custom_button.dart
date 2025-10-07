import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String data;
  final Color? color;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.data,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          width: double.infinity,
          height: 50,
          alignment: Alignment.center,
          child: Text(
            data,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 20,
              color: Theme.of(context).textTheme.displayLarge!.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
