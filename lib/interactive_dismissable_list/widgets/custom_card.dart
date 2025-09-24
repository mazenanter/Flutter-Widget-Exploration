import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.title,
    required this.checked,
    required this.onPressed,
  });
  final String title;
  final bool checked;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Icon(Icons.drag_handle),
              SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  decoration: checked ? TextDecoration.lineThrough : null,
                ),
              ),
              Spacer(),
              IconButton(
                onPressed: onPressed,
                icon: Icon(
                  checked ? Icons.check_box : Icons.check_box_outline_blank,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
