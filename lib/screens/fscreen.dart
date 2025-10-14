import 'package:dhikr_app/models/card_model.dart';
import 'package:dhikr_app/wedgits/Cardwidget.dart';
import 'package:flutter/material.dart';


class Fscreen extends StatefulWidget {
   Fscreen({super.key});
  

  @override
  State<Fscreen> createState() => _FscreenState();
}

class _FscreenState extends State<Fscreen> {
  int count1 = 0;
  int count2 = 0;
  int count3 = 0;
  
  late final List<CardItem> items =  [
    CardItem(dhikrText: "سبحان الله", counter: count1),
    CardItem(dhikrText: "الحمدلله", counter: count2),
    CardItem(dhikrText: " الله أكبر", counter: count3),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:  Text("أذكـــار",style: TextStyle(color: Colors.white , fontSize: 30 ,fontWeight: FontWeight.bold)), backgroundColor: Colors.cyan,),
      body: Column(
        children: [
         ...items.map((e) => Cardwidget(cardItem: e),).toList(),
         SizedBox(height: 25,),
         MaterialButton(
          padding: EdgeInsets.symmetric(horizontal: 50 , vertical: 10),
          color: Colors.cyan,
          onPressed: (){
          setState(() {
            for (var item in items) {
            item.counter = 0;}
          });
         }, 
         child: Text("إعــادة", style: TextStyle(color: Colors.white , fontSize: 26 , fontWeight: FontWeight.w700),),
         )
        ],
      ),
      );
  }
}