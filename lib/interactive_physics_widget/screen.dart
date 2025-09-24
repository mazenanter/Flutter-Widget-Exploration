import 'package:flutter/material.dart';
import 'package:flutter_widget_exploration/interactive_physics_widget/widgets/custom_drag_target.dart';
import 'package:flutter_widget_exploration/interactive_physics_widget/widgets/custom_dragable.dart';

class InteractivePhysicsWidgetScreen extends StatefulWidget {
  const InteractivePhysicsWidgetScreen({super.key});

  @override
  State<InteractivePhysicsWidgetScreen> createState() =>
      _InteractivePhysicsWidgetScreenState();
}

class _InteractivePhysicsWidgetScreenState
    extends State<InteractivePhysicsWidgetScreen> {
  List<Color> colors = [Colors.red, Colors.blue, Colors.green];
  List<Color> dragTargetColors = [
    Colors.red.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
  ];
  List<Color> dataColors = [Colors.red, Colors.blue, Colors.green];
  List<Color?> acceptedColors = [null, null, null];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Physics playground'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                3,
                (index) => CustomDraggable(
                  dataColor: dataColors[index],
                  containerColor: colors[index],
                  draggingColor: dragTargetColors[index],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                3,
                (index) => CustomDragTarget(
                  index: index,
                  borderColor: colors[index],
                  defaultColor: dragTargetColors[index],
                  acceptedColor: acceptedColors[index],
                  onAccept: (Color color) {
                    setState(() {
                      acceptedColors[index] = color;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
