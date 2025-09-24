import 'package:flutter/material.dart';
import 'package:flutter_widget_exploration/interactive_dismissable_list/widgets/custom_card.dart';
import 'package:flutter_widget_exploration/interactive_dismissable_list/widgets/custom_dialog.dart';

class InteractiveDissmissableListScreen extends StatefulWidget {
  const InteractiveDissmissableListScreen({super.key});

  @override
  State<InteractiveDissmissableListScreen> createState() =>
      _InteractiveDissmissableListScreenState();
}

class _InteractiveDissmissableListScreenState
    extends State<InteractiveDissmissableListScreen> {
  List<String> titles = [
    'Practice Widget Catalog',
    'Complete Flutter assignment',
    'Review Clean Architeture',
  ];
  int selectedIndex = -1;
  List<bool> checkedList = [];
  @override
  void initState() {
    super.initState();
    checkedList = List.filled(titles.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager'), centerTitle: true),
      body: ReorderableListView(
        onReorder: _onReorder,
        children: List.generate(titles.length, (index) {
          return Dismissible(
            key: ValueKey<String>(titles[index]),
            background: _backgroundContainer(),
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.endToStart) {
                final bool? confirmDelete = await showDialog(
                  context: context,
                  builder: (context) {
                    return CustomDialog(titles: titles, index: index);
                  },
                );
                if (confirmDelete == true) {
                  String removedItemTitle = titles[index];
                  int removedItemIndex = index;
                  setState(() {
                    titles.removeAt(index);
                  });

                  // ignore: use_build_context_synchronously
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Item deleted'),
                      action: SnackBarAction(
                        label: 'Undo',
                        onPressed: () {
                          setState(() {
                            titles.insert(removedItemIndex, removedItemTitle);
                          });
                        },
                      ),
                    ),
                  );
                  return true;
                } else {
                  return false;
                }
              }
              return null;
            },
            child: CustomCard(
              title: titles[index],
              checked: checkedList[index],
              onPressed: () {
                setState(() {
                  checkedList[index] = !checkedList[index];
                });
              },
            ),
          );
        }),
      ),
    );
  }

  Container _backgroundContainer() {
    return Container(
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: 20),

      decoration: BoxDecoration(color: Colors.red),
      child: Icon(Icons.delete, color: Colors.white),
    );
  }

  void _onReorder(oldIndex, newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = titles.removeAt(oldIndex);
      titles.insert(newIndex, item);
    });
  }
}
