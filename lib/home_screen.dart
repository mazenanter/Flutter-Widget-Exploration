import 'package:flutter/material.dart';
import 'package:flutter_widget_exploration/interactive_dismissable_list/screen.dart';
import 'package:flutter_widget_exploration/interactive_physics_widget/screen.dart';
import 'package:flutter_widget_exploration/sequential_loading_dots/screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget> items = [
      HomeContainer(
        title: 'Dismissable List',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => InteractiveDissmissableListScreen(),
            ),
          );
        },
      ),
      HomeContainer(
        title: 'Physics playground',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return InteractivePhysicsWidgetScreen();
              },
            ),
          );
        },
      ),
      HomeContainer(
        title: 'Sequential loading dots',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SequentialLoadingDots()),
          );
        },
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: Wrap(
        children: List.generate(items.length, (index) {
          return items[index];
        }),
      ),
    );
  }
}

class HomeContainer extends StatelessWidget {
  const HomeContainer({super.key, required this.title, required this.onTap});
  final String title;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.greenAccent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(title),
          ),
        ),
      ),
    );
  }
}
