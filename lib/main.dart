import 'package:dhikr_app/screens/fscreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DhikrApp());
}

class DhikrApp extends StatefulWidget {
  const DhikrApp({super.key});

  @override
  State<DhikrApp> createState() => _DhikrAppState();
}

class _DhikrAppState extends State<DhikrApp> {
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Fscreen(),);
     
  }
}
