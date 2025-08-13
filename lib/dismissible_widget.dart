import 'package:flutter/material.dart';

class DismissibleWidget extends StatefulWidget {
  const DismissibleWidget({super.key});

  @override
  State<DismissibleWidget> createState() => _DismissibleWidgetState();
}

class _DismissibleWidgetState extends State<DismissibleWidget> {
  List<String> fruits = ["Orange", "Apple", "Mango", "Banana", "Guava"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dismissible Widget"),
      backgroundColor: Colors.indigo,),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          final fruit = fruits[index];
          return Dismissible(
            key: Key(fruit),
            background: Container(
              color: Colors.red,),
              secondaryBackground: Container
              (color: Colors.green,),
            child: Card(
              elevation: 0,
              child: ListTile(title: Text(fruits[index]))),

            onDismissed: (direction) {
              if (direction == DismissDirection.startToEnd) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Fruits at $index is removed"),
                    backgroundColor: Colors.red,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Fruits at $index is removed"),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}
