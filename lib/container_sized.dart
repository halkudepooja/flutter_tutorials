import 'package:flutter/material.dart';

class Container_Sized extends StatelessWidget {
  const Container_Sized({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Container and Sized Box"),
        backgroundColor: Colors.indigoAccent,
      ),
      body: Center(
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            border: Border.all(color: Colors.white),
            shape: BoxShape.rectangle,
            boxShadow: [
              BoxShadow(blurRadius: 20, color: Colors.grey, spreadRadius: 10),
            ],
          ),
          child: Center(
            child: Text(
              "Hello",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Times New Roman",
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),

      // SizedBox(
      //   height: 40,
      //   width: 40,
      //   child: Text("Hello"),
      // ),
    );
  }
}
