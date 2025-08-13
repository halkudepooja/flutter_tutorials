import 'package:flutter/material.dart';

class ListGrid extends StatefulWidget {
  const ListGrid({super.key});

  @override
  State<ListGrid> createState() => _ListGridState();
}

class _ListGridState extends State<ListGrid> {
  List<String> friuts = [
    'Apple',
    'Banana',
    'Mango',
    'Orange',
    'Watermelon',
    'Pineapple',
    'Grapes',
    'Peach',
    'Strawberry',
    'Papaya',
    'Guava',
    'Kiwi',
    'Lichi',
  ];

  Map fruit_person = {
    'fruits': [
      'Apple',
      'Banana',
      'Mango',
      'Orange',
      'Watermelon',
      'Pineapple',
      'Grapes',
      'Peach',
      'Strawberry',
      'Papaya',
      'Guava',
      'Kiwi',
      'Lichi',
    ],
    'names': ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List and Grid"),

        backgroundColor: Colors.red,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.home))],
        elevation: 0,
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        //this example works for grid view
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            // crossAxisSpacing: 10,
            // mainAxisSpacing: 20,
            // childAspectRatio: 2/3,
            crossAxisCount: 3,
          ),
          itemCount: friuts.length,
          itemBuilder: (context, index) {

            return Card(child: Center(
              
              child: 
            
            GestureDetector(
              onTap: () {

                SnackBar snackBar=SnackBar(content: Text("You have pressed ${friuts[index]}",
                style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 2 ),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),),
                  action: SnackBarAction(label: 'Undo', onPressed: (){},textColor: Colors.blueAccent,),
                
                );
                
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Text(friuts[index]))));
          },
        ),
      ),

      //this example works for list view
      //  child:ListView.builder(
      //   itemBuilder: (context, index) {
      //     return Card(

      //       // color: Colors.blue,
      //       // borderOnForeground: true,
      //       elevation: 10,
      //       margin: EdgeInsets.all(10),
      //       child: ListTile(
      //         onTap: () {
      //           print(fruit_person['fruits'][index]);
      //         },
      //         leading: Icon(Icons.add),
      //         trailing: Icon(Icons.delete),
      //         title: Text(fruit_person['fruits'][index]),
      //         subtitle: Text(fruit_person['names'][index]),
      //       ),
      //     );
      //   },
      // ),

      // SizedBox(
      //   height: MediaQuery.of(context).size.height,
      //   width: MediaQuery.of(context).size.width,

      //   child: ListView(
      //     scrollDirection: Axis.vertical,
      //     padding: EdgeInsets.all(10),
      //     physics: BouncingScrollPhysics(
      //       parent: AlwaysScrollableScrollPhysics(),
      //     ),
      //     children: [
      //       Card(
      //         color: Colors.blue,
      //         borderOnForeground: true,
      //         elevation: 10,
      //         margin: EdgeInsets.all(10),
      //         child: ListTile(
      //           onTap: () {

      //           },

      //           title: Text("Fruits category"),
      //           subtitle: Text("Apple"),
      //           leading: Icon(Icons.add),
      //           trailing: Icon(Icons.remove),
      //         ),
      //       ),

      //        Card(
      //         color: Colors.blue,
      //         borderOnForeground: true,
      //         elevation: 10,
      //         margin: EdgeInsets.all(10),
      //         child: ListTile(
      //           onTap: () {

      //           },

      //           title: Text("Animal category"),
      //           subtitle: Text("Lion"),
      //           leading: Icon(Icons.add),
      //           trailing: Icon(Icons.remove),
      //         ),
      //       ),

      //        Card(
      //         color: Colors.blue,
      //         borderOnForeground: true,
      //         elevation: 10,
      //         margin: EdgeInsets.all(10),
      //         child: ListTile(
      //           onTap: () {

      //           },

      //           title: Text("Vegetable category"),
      //           subtitle: Text("Tomato"),
      //           leading: Icon(Icons.add),
      //           trailing: Icon(Icons.remove),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
