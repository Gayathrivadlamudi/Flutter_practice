import 'package:flutter/material.dart';
void main(){
  runApp(Roww());
}
class Roww extends StatelessWidget{
  const Roww({super.key});
  @override 
  Widget build(BuildContext context){
      return MaterialApp(
       home:Scaffold(
        appBar: AppBar(title: Text("This is about Row widget"),), 
        body:Row(
           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          Container(
            height: 100.0,
            padding: EdgeInsets.all(5.0),
            decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(36),
            ),
            child:Center( child: Text("first container"),),
          ),
           Container(
            padding: EdgeInsets.all(10.0),
           height: 100.0,
            decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(36),
            ),
             child:Center(child: Text("second container")),
          ),
           Container(
            padding: EdgeInsets.all(10.0), 
            height: 100.0, 
            decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(36),
            ),
            child: Center(child: Text("third container"),),
          ),
        ],
        )
       ),
       );
  }
}