import 'package:flutter/material.dart';

class TabBarDemo extends StatefulWidget {
  const TabBarDemo({super.key});

  @override
  State<TabBarDemo> createState() => _TabBarDemoState();
}

class _TabBarDemoState extends State<TabBarDemo> {

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 3,
      
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          title: Text("Tab Bar Demo", style: TextStyle(color: Colors.white)),
          bottom: TabBar(
            indicatorColor: Colors.black,
            dividerColor: Colors.red,
            indicatorWeight: 10,
            
            tabs: [
              Tab(
                child: Column(
                  children: [
                    Icon(Icons.home, color: Colors.white),
                    Text("Home", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              Tab(
                child: Column(
                  children: [
                    Icon(Icons.chat, color: Colors.white),
                    Text("Chat", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              Tab(
                child: Column(
                  children: [
                    Icon(Icons.contact_page, color: Colors.white),
                    Text("Contact", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            Center(child: Text("HOME")),
            Center(child: Text("CHAT")),
            Center(child: Text("CONTACT")),
          ],
        ),
      ),
    );
  }
}
