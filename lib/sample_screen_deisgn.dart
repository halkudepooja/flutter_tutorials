import 'package:flutter/material.dart';

class Screendesign extends StatefulWidget {
  const Screendesign({super.key});

  @override
  State<Screendesign> createState() => _ScreendesignState();
}

class _ScreendesignState extends State<Screendesign> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen Design Sample"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Red Container
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.red,
              ),
              SizedBox(height: 20),

              // Green Container
              Container(
                height: 100,
                width: double.infinity,
                color: Colors.green,
              ),
              SizedBox(height: 20),

              // Circle Avatar
              CircleAvatar(radius: 30),
              SizedBox(height: 20),

              // Elevated Button with styled text
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  elevation: 10,
                  shadowColor: Colors.black,
                  padding: EdgeInsets.all(10),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("You have pressed Text Button")),
                  );
                },
                child: Text(
                  "Click Here",
                  style: TextStyle(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blueGrey,
                    decorationStyle: TextDecorationStyle.dotted,
                    decorationThickness: 2,
                    fontFamily: 'Times New Roman',
                    letterSpacing: 2,
                    wordSpacing: 2,
                    textBaseline: TextBaseline.ideographic,
                    height: 2,
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Button Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: () {}, child: Text("Submit")),
                  ElevatedButton(onPressed: () {}, child: Text("Cancel")),
                  ElevatedButton(onPressed: () {}, child: Text("Reset")),
                ],
              ),
              SizedBox(height: 20),

              // TextField
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                  labelText: "Enter your name",
                  hintText: "Enter your name",
                  suffixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 20),

              // Asset Image Container
              Container(
                height: 200,
                width: 200,
                color: Colors.red,
                child: ImageIcon(
                  AssetImage("assets/masha.jpg"),
                  size: 200,
                ),
              ),
              SizedBox(height: 20),

              // Network Image Container
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://m.media-amazon.com/images/M/MV5BZjhmZmFkZjktYjIxNy00YmQyLWI0ZTAtNGM1N2FmMzAyOTQxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
                    ),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 20),

              Divider(color: Colors.black, thickness: 2),
              SizedBox(height: 20),

              // ListView inside fixed height to avoid overflow
              SizedBox(
                height: 300,
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(),
                      title: Text("Item $index"),
                      subtitle: Text("Sub Item $index"),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
