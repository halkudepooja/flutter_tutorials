import 'package:flutter/material.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Theme.of(context).primaryColor,

          child: ListView(
            children: [
              DrawerHeader(

                padding: EdgeInsets.zero,
                child: Container(
                 // color: Colors.white,
                  padding: EdgeInsets.all(10),
                  child: Row(children: [
                    CircleAvatar(radius: 40,
                    backgroundImage: NetworkImage("https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHw%3D&w=1000&q=80"),)

                    ,SizedBox(
                      width: 10),
                      Column
                      (mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                      Text("MICHAEL JACKSON", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                      Text("jackson@example.com", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),),
                      ],)
                    
                  ],
                ),
                ),
              ),
              ListTile(leading: Icon(Icons.folder), title: Text("My Files")),
              ListTile(leading: Icon(Icons.group), title: Text("Shared With me")),
              ListTile(leading: Icon(Icons.star), title: Text("Starred")),
                            ListTile(leading: Icon(Icons.delete), title: Text("Trash")),
              ListTile(leading: Icon(Icons.upload), title: Text("Upload")),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Divider(
                  
                  color: Colors.white,
                
                  thickness: 2,
                ),
              ),
              ListTile(leading: Icon(Icons.share), title: Text("Share")),
                            ListTile(leading: Icon(Icons.logout), title: Text("Logout")),


            ],
          ),
        ),
      ),
      appBar: AppBar(title: Text("My Drawer"), backgroundColor: Colors.indigo),
      body: Container(child: Center(child: Text("Hey There"))),
    );
  }
}
