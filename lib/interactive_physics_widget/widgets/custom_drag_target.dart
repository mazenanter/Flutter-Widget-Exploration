import 'package:flutter/material.dart';

class CustomDragTarget extends StatelessWidget {
  const CustomDragTarget({
    super.key,
    required this.index,
    required this.borderColor,
    required this.defaultColor,
    required this.acceptedColor,
    required this.onAccept,
  });

  final int index;
  final Color borderColor;
  final Color defaultColor;
  final Color? acceptedColor;
  final void Function(Color) onAccept;

  @override
  Widget build(BuildContext context) {
    return DragTarget<Color>(
      onWillAcceptWithDetails: (data) {
        return data.data == borderColor;
      },
      onAcceptWithDetails: (data) {
        onAccept(data.data);
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: acceptedColor ?? defaultColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(width: 3, color: borderColor),
          ),
          child:
              acceptedColor != null
                  ? Icon(Icons.check, color: Colors.white, size: 24)
                  : null,
        );
      },
    );
  }
}
