import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Buttons in Flutter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.indigo),
                elevation: WidgetStateProperty.all(10),
                overlayColor: WidgetStateProperty.all(Colors.white),
                padding: WidgetStateProperty.all(EdgeInsets.all(20)),
              ),

              onPressed: () {
                SnackBar snackBar = SnackBar(
                  content: Text("You have pressed Text Button"),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Text(
                "Text Button",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              style: ButtonStyle(shape: 
              WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)))  ,
                backgroundColor: WidgetStateProperty.all(Colors.indigo),
                elevation: WidgetStateProperty.all(10),
                overlayColor: WidgetStateProperty.all(Colors.white),
                padding: WidgetStateProperty.all(EdgeInsets.all(10)),
              ) ,
              onPressed: () {
                SnackBar snackBar = SnackBar(
                  content: Text("You have pressed Elevated Button"),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Text(
                "Elevated Button",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
