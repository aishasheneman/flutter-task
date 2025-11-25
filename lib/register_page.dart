import 'package:flutter/material.dart';
import 'file_helper.dart';
import 'home_page.dart';

class RegisterPage extends StatelessWidget {
  final userController = TextEditingController();
  final passController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String msg="";

  void saveUser(BuildContext context) async {
    await FileHelper.addUser(userController.text, passController.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(username: userController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Create Account ",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: userController,
                decoration: InputDecoration(
                  labelText: "username",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a username";
                  }
                  if (value.length < 3) {
                    return "Username must be at least 3 characters long";
                  }
                  return null;
                },
              ),

              SizedBox(height: 25),
              TextFormField(
                controller: passController,
                decoration: InputDecoration(
                  labelText: "password",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a password";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters long";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Text(msg , style: TextStyle(color: Colors.red),),
              ElevatedButton(
                child: Text("create account"),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    saveUser(context);
                  }
                } ,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
