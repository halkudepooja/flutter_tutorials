import 'package:flutter/material.dart';

class BottomSheetDemo extends StatelessWidget {
  const BottomSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
       AppBar(
        title: Text(
          "Bottom Sheet Widget",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: 
      ElevatedButton(
        onPressed: () {
          shwoMyBottomSheet(context);
        },
        child: Text(
          "Click to show Bottom Sheet",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  shwoMyBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.indigo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          // bottomLeft: Radius.circular(20),
          // bottomRight: Radius.circular(20),
        ),
      ),
      isDismissible: false,

      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text("Option 1"), subtitle: Text("C")),
            ListTile(title: Text("Option 2"), subtitle: Text("C++")),
            ListTile(title: Text("Option 3"), subtitle: Text("Java")),
            ListTile(title: Text("Option 4"), subtitle: Text("Flutter")),
          ],
        );
      },
    );
  }
}
