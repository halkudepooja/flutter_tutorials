import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';



class speedDialScreen extends StatelessWidget {
    
  // Builds the SpeedDial with three action buttons
  SpeedDial buildSpeedDial() {
    return SpeedDial(
      animatedIcon: AnimatedIcons.menu_close, 
      animatedIconTheme: IconThemeData(size: 28.0), 
      backgroundColor: Colors.green, 
      foregroundColor: Colors.white, 
      visible: true, 
      curve: Curves.bounceInOut, // Animation curve
      
      children: [
        SpeedDialChild(
          
          // Read action icon
          child: Icon(Icons.chrome_reader_mode, color: Colors.white),
          
          // Button background color
          backgroundColor: Colors.green, 
          
          // Action on tap
          onTap: () => print('Pressed Read Later'),
          
          // Button label
          label: 'Read', 
          
          // Label style
          labelStyle: TextStyle(fontWeight: FontWeight.w500, color: Colors.white), 
          
          // Label background color
          labelBackgroundColor: Colors.black, 
        ),
        SpeedDialChild(
            
          // Write action icon
          child: Icon(Icons.create, color: Colors.white), 
          backgroundColor: Colors.green,
          onTap: () => print('Pressed Write'),
          label: 'Write',
          labelStyle: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
          labelBackgroundColor: Colors.black,
        ),
        SpeedDialChild(
            
          // Code action icon
          child: Icon(Icons.laptop_chromebook, color: Colors.white), 
          backgroundColor: Colors.green,
          onTap: () => print('Pressed Code'),
          label: 'Code',
          labelStyle: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
          labelBackgroundColor: Colors.black,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      // Hide debug banner
      debugShowCheckedModeBanner: false, 
      home: Scaffold(
        appBar: AppBar(
            
          // AppBar title
          title: Text('Geeks for Geeks'),
          
          // AppBar background color
          backgroundColor: Colors.green, 
          
          // AppBar text color
          foregroundColor: Colors.white, 
        ),
        body: SafeArea(
          child: Center(
            child: Text(
              'Welcome to GFG!',
              style: TextStyle(
                
                // Text size
                fontSize: 30.0, 
                
                // Text color
                color: Colors.green, 
                
                // Bold text
                fontWeight: FontWeight.bold, 
              ),
            ),
          ),
        ),
        
        // Add SpeedDial as FAB
        floatingActionButton: buildSpeedDial(), 
      ),
    );
  }
}