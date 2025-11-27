
import 'package:all_concepts/screens/indexpage.dart';
import 'package:all_concepts/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() async {
   WidgetsFlutterBinding.ensureInitialized();
  
  final prefs = await SharedPreferences.getInstance();
  final username = prefs.getString("username");

  runApp(MyApp(startPage: username == null ? Login() : Indexpage()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.startPage});
  final Widget startPage;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:widget.startPage,
    );
  }
}