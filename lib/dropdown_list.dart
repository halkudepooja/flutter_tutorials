import 'package:flutter/material.dart';

class DropDownDemo extends StatefulWidget {
  const DropDownDemo({super.key});

  @override
  State<DropDownDemo> createState() => _DropDownDemoState();
}

class _DropDownDemoState extends State<DropDownDemo> {
  String selectedValue = 'Orange';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dropdown List")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              color: Colors.white,
              height: 50,
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: DropdownButton<String>(
                value: selectedValue,
                isExpanded: true,
                dropdownColor: Colors.indigo,
                icon: Icon(Icons.arrow_drop_down, color: Colors.black),
                underline: SizedBox(),
                items:
                    <String>['Orange', 'Apple', 'Banana', 'Mango'].map((
                      String value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value, // ✅ now matches String
                        child: Text(
                          value,
                          style: TextStyle(color: Colors.black),
                        ),
                      );
                    }).toList(),
                onChanged: (String? value) {
                  setState(() {
                    selectedValue = value!;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
