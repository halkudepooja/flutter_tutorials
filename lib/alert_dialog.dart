import 'package:flutter/material.dart';

class AlertDialogDemo extends StatelessWidget {
  const AlertDialogDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Alert Dialog")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showMyDailog(context);
          },
          child: Text("Click to show Alert Dialog"),
        ),
      ),
    );
  }

  showMyDailog(BuildContext context) {
    return showDialog(
      builder:
          (context) => AlertDialog(
            //backgroundColor: Colors.deepPurple,
            title: Text("Alert Dailog"),
            content: Text("This is Alert Dailog"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Ok"),
              ),
            ],
          ),
      context: context,
    );
  }
  
}


