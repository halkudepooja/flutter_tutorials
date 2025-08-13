import 'package:flutter/material.dart';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Tooltip(
            message: "Logout",
            child: Icon(Icons.logout, color: Colors.white),
          ),
        ],
        title: Text(
          "Widgets in Flutter",
          style: TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: _myWidgets(),
    );
  }

  _myWidgets() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Text Widget",
              style: TextStyle(
                color: Colors.indigo,
                fontSize: 20,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.text_format),
                label: Text("TextForm Field Widget"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.indigo),
              ),
              onPressed: () {
                final SnackBar snackBar = SnackBar(
                  content: Text(
                    "This is Snackbar Widget",
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.all(10),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(label: "Undo", onPressed: () {}),
                  duration: Duration(seconds: 3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Text(
                "Elevated Button",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("This is Dialog"),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text("Outlined Button"),
            ),
            SizedBox(height: 20),
            Container(
              height: 50,
              width: 50,
              color: Colors.deepPurple,
              margin: EdgeInsets.all(10),
            )
          ],
        ),
      ),
    );
  }
}
