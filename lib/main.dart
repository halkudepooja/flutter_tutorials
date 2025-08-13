import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tutorials/flutter_animations/animation.dart';
import 'package:flutter_tutorials/customWidgets/timer_countdown.dart';
import 'package:flutter_tutorials/customWidgets/toggleswitch.dart';
import 'package:flutter_tutorials/logicbuilding/retry_api.dart';
import 'package:flutter_tutorials/offline_data_dbstore/profile_page_screen.dart';
import 'package:flutter_tutorials/riverpod/riverpod_Example.dart';
import 'package:flutter_tutorials/riverpod/speed_dial.dart';
import 'dart_20_ui.dart';
import 'logicbuilding/infinite_scroll_list.dart';

Future<void> main() async {
  runApp(const MyApp());
}
// void main() {
//   runApp(MaterialApp(
//     home: Scaffold(
//       appBar: AppBar(title: Text('Infinite Scroll')),
//       body:RetryDemoApp(),
//       /// InfiniteScrollList(),
//     ),
//   ));
// }

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Welcome to Flutter and Dart Programming",
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.deepPurple,
      ),
      home:
      //AnimationApp(),
      
      // InfiniteScrollList(),
       //Day20UI()

      //const ProviderScope(child: RiverpodExample()),
      PhysicsCardDragDemo(),
      //speedDialScreen()
      //Day20UI(), //Complex ui clone (instagram UI)
      // Screendesign(),
      // Day19UI()
      //GeoLocatorDemo(),
      // ImagePickerDemo(),

      //TabBarDemo(),

      //StackPositioned()
      //ApplicatiomForm(),

      //DropDownDemo(),
      //BottomNavigation(),

      //BottomSheetDemo(),
      //AlertDialogDemo(),

      //ImageWidget(),

      //MyDrawer()

      //DismissibleWidget()

      //ListGrid(),
      // ButtonWidget()
      //RowsColumns()
      //Container_Sized(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int counter = 0;
  void increamentCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "This is my HomePage",
          maxLines: 1,
          style: TextStyle(
            color: Colors.indigo,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            decoration: TextDecoration.underline,
            decorationColor: Colors.blueGrey,
            decorationStyle: TextDecorationStyle.dotted,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text('$counter', style: Theme.of(context).textTheme.headlineMedium),
            FloatingActionButton(
              onPressed: () {
                increamentCounter();
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
