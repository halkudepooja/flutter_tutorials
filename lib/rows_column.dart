import 'package:flutter/material.dart';

class RowsColumns extends StatelessWidget {
  const RowsColumns({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigoAccent,
        title: Text("Rows Column Layout"),
      ),
      body: Container(
        color: Colors.grey.shade600,
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Column1"),
                SizedBox(height: 10),
                Text("COlumn2"),
                SizedBox(height: 10),
                Text("Column 3"),
              ],
            ),
            SizedBox(height: 40,),
            Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(color: Colors.red,height: 50,width: 50,),
              SizedBox(width: 10,),
              
              Container(color: Colors.green,height: 50,width: 50,),
                            SizedBox(width: 10,),

              Container(color: Colors.blue,height: 50,width: 50,),
                            SizedBox(width: 10,),

              Container( color: Colors.deepPurple,height: 50,width: 50,),
                            SizedBox(width: 10,),

  Container(color: Colors.indigo,height: 50,width: 50,),
                            SizedBox(width: 10,),

              Container( color: Colors.deepOrange,height: 50,width: 50,),
                            SizedBox(width: 10,),
Container( color: Colors.teal,height: 50,width: 50,),
            ],
            
            )
          ],

        ),
      ),
    );
  }
}
