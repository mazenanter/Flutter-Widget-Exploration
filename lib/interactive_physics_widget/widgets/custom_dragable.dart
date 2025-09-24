import 'package:flutter/material.dart';

class CustomDraggable extends StatelessWidget {
  const CustomDraggable({
    super.key,
    required this.dataColor,
    required this.containerColor,
    required this.draggingColor,
  });

  final Color dataColor, containerColor, draggingColor;

  @override
  Widget build(BuildContext context) {
    return Draggable<Color>(
      data: dataColor,
      childWhenDragging: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(color: draggingColor, shape: BoxShape.circle),
      ),
      feedback: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: containerColor,
          shape: BoxShape.circle,
        ),
      ),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: containerColor,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
