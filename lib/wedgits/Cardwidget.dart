import 'package:dhikr_app/models/card_model.dart';
import 'package:flutter/material.dart';

class Cardwidget extends StatefulWidget {
  const Cardwidget({super.key, required this.cardItem});
  final CardItem cardItem;
  

  @override
  State<Cardwidget> createState() => _CardwidgetState();
}

class _CardwidgetState extends State<Cardwidget> {


  @override
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50 , right: 50 , top: 20 , bottom: 10),
      child: Card(
            elevation:3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              SizedBox(height: 10,),
              Text(widget.cardItem.dhikrText, style: TextStyle(fontSize: 30 , fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text("${widget.cardItem.counter}" , style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  height: 40,
                  width: 130,
                  child: MaterialButton(
                    color: Colors.cyan,
                    
                    onPressed: (){
                    setState(() {
                      widget.cardItem.counter++;
                    });
                  },
                   child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("إضافة", style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.bold),),
                      Icon(Icons.add, color: Colors.white,),
                    ],
                  )),
                ),
              ),
              SizedBox(height: 25),
            ],),
          ),
    );
  }
}