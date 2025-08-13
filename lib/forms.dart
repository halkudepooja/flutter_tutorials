import 'package:flutter/material.dart';

class ApplicatiomForm extends StatefulWidget {
  const ApplicatiomForm({super.key});

  @override
  State<ApplicatiomForm> createState() => _ApplicatiomFormState();
}

class _ApplicatiomFormState extends State<ApplicatiomForm> {
  final key = GlobalKey<FormState>();
  String firstName = '', lastName = '', email = '', password = '';

  trySubmit() {
    final isValid = key.currentState!.validate();
    if (isValid) {
     // submitForm();
      key.currentState!.save();
      print(firstName);
      print(lastName);
      print(email);
      print(password);
    } else {
      print("Invalid Data...");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Application Form")),
      body: Center(
        child: Form(
          key: key,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                TextFormField(
                  decoration: InputDecoration(
                    // border: OutlineInputBorder(),
                    hintText: "Enter your first name",
                    // labelText: "First Name",
                  ),
                  key: ValueKey('firstName'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your first name";
                    }
                    return null;
                  },

                  onSaved: (newValue) {
                    firstName = newValue.toString();
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(hintText: "Enter Your Last Name"),
                  key: ValueKey('lastName'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your last name";
                    }
                    return null;
                  },
                  onSaved: (newValue) {
                    lastName = newValue.toString();
                  },
                ),

                SizedBox(height: 10),

                TextFormField(
                  decoration: InputDecoration(hintText: "Enter Your Email"),
                  key: ValueKey('email'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter you Email";
                    }
                    return null;
                  },
                  onSaved: (newValue) {
                    email = newValue.toString();
                  },
                ),

                SizedBox(height: 10),

                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: "Enter Your Password"),
                  key: ValueKey('password'),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter you Password";
                    } else if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  onSaved: (newValue) {
                    password = newValue.toString();
                  },
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    trySubmit();
                  },
                  child: Text("Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  void submitForm() {}
}
