// import 'package:dart_flutter_learning/alert_dialog.dart';
// import 'package:dart_flutter_learning/dismissible_widget.dart';
// import 'package:dart_flutter_learning/image_widget.dart';
// import 'package:flutter/material.dart';

// class BottomNavigation extends StatefulWidget {
//   const BottomNavigation({super.key});

//   @override
//   State<BottomNavigation> createState() => _BottomNavigationState();
// }

// class _BottomNavigationState extends State<BottomNavigation> {
//   int selectedIndex = 0;
//   List<Widget> widgets = [Text("Home"), Text("Search"), Text("Settings")];

//   void onTapped(index) {
//     setState(() {
//       selectedIndex = index;
//     });
//     pageController.jumpToPage(index);
//   }

//   PageController pageController = PageController(initialPage: 0);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Bottom Navigation")),
//       body: PageView(
//         controller: pageController,
//         children: [AlertDialogDemo(), DismissibleWidget(), ImageWidget()],
//       ),

//       //Center(child: widgets.elementAt(selectedIndex)),
//       bottomNavigationBar: BottomNavigationBar(
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
//             backgroundColor: Colors.blue,
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: "Search",
//             backgroundColor: Colors.green,
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: "Settings",
//             backgroundColor: Colors.yellow,
//           ),
//         ],
//         currentIndex: selectedIndex,
//         onTap: onTapped,
//         selectedItemColor: Colors.red,
//         unselectedItemColor: Colors.green,
//         showUnselectedLabels: true,
//       ),
//     );
//   }
// }
