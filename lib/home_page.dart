import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  final String username;

  HomePage({required this.username});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home " , style: TextStyle(color: Colors.white , fontSize: 25),),
      ),
      body: Center(
        child: Text(
          "مرحباً $username 👋",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}
