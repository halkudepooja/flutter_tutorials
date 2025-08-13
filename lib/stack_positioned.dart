import 'package:flutter/material.dart';

class StackPositioned extends StatefulWidget {
  const StackPositioned({super.key});

  @override
  State<StackPositioned> createState() => _StackPositionedState();
}

class _StackPositionedState extends State<StackPositioned> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stack and Positioned Widget")),
      body: Container(
        color: Colors.blue,
        child: Center(
          child: Stack(
            children: [
              Positioned(
                top: 100,
                child: Container(
                  // color: Colors.red,
                  height: 300,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    image: DecorationImage(
                      image: AssetImage("assets/masha.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                top:90,
                child: Container(
                height: 50,
                width: 50,
                color: Colors.yellow,

              )),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                height: 50,
                width: 50,
                color: Colors.green,)),

              // Center(
              //   child: Container(height: 400, width: 400, color: Colors.yellow),
              // ),
              // Center(
              //   child: Container(height: 200, width: 200, color: Colors.red),
              // ),
              // Center(
              //   child: Container(height: 100, width: 100, color: Colors.green),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
