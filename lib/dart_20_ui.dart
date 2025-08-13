import 'package:flutter/material.dart';

class Day20UI extends StatelessWidget {
  const Day20UI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        leading: Icon(Icons.arrow_back_ios),
        title: Text(
          "Wanda.S",
          style: TextStyle(
              color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
          child: Column(
        children: [
          Container(
            height: 200,
            //color: Colors.red,
            child: Row(
              children: [
                Container(
                  // color: Colors.purple,
                  width: 170,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cmFuZG9tJTIwcGVvcGxlfGVufDB8fDB8fHww'),
                        radius: 60,
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        "Wanda S.",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "Photographer/NewYork",
                        style: TextStyle(fontSize: 14),
                      )
                    ],
                  ),
                ),
                Expanded(
                    child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            profileDetails("150", "Posts"),
                            SizedBox(
                              width: 10,
                            ),
                            profileDetails("5k", "Followers"),
                            SizedBox(
                              width: 10,
                            ),
                            profileDetails("100", "Following")
                          ],
                        ),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                  height: 50,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(5))),
                                          backgroundColor: Colors.indigo),
                                      onPressed: () {},
                                      child: Text(
                                        "Follow",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 18),
                                      ))),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Container(
                              height: 60,
                              width: 49,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.indigo, width: 2),
                                  //  color: Colors.amber,
                                  shape: BoxShape.circle),
                              child: Icon(
                                Icons.arrow_downward,
                                color: Colors.indigo,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  // color: Colors.orange,
                ))
              ],
            ),
          ),
          Container(
            height: 120,
            // color: Colors.green,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                        margin: EdgeInsets.all(5),
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: NetworkImage(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdzldDn6MoHlZAiaH3F-6rvECLhh4U2sFXfg&s')),
                            //color: Colors.orange,
                            shape: BoxShape.circle)),
                    Text("Title")
                  ],
                );
              },
            ),
          ),
          // Container(
          //   height: 100,
          //   color: Colors.blue,
          // ),
          Expanded(
            child: Container(
              //color: Colors.yellow,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4),
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4ex67mRZfGjCevAO_IBeVsrejeXA9i9mUROyI3qgOiA0HCz4wUiRsQtU&s')),
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.indigo)),
                    height: 150,
                    width: 150,
                    //  color: Colors.red,
                  );
                },
              ),
            ),
          )
        ],
      )),
    );
  }

  Widget profileDetails(String text1, text2) {
    return Column(
      children: [
        Text(
          text1,
          style: TextStyle(fontSize: 20),
        ),
        Text(
          text2,
          style: TextStyle(fontSize: 20),
        ),
      ],
    );
  }
}
