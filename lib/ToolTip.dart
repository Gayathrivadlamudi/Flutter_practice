//A tooltip is a material design which provides text labels for buttons
//properties of tooltip:
//1)message:it is message displays when we hover over a button or any widget ,if we give only meesage it will not show when we
//hover over on tooltip it will not immediatley show the message only on longpressing it will show
//so we need to give timeduration
//2)height:it increase the height of message and this is given in TextStyle
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home: ToolTip(),));
}
class ToolTip extends StatefulWidget{
  const ToolTip({super.key});
  @override
  _ToolTipState createState()=> _ToolTipState();
}
class _ToolTipState extends State<ToolTip>{
  @override
  Widget build(BuildContext context){
      return Scaffold(appBar: AppBar(title: Text("ToolTip"),),
      body:
      Center(
        child: Container(
          
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(width:1.6,color: Colors.black),
          borderRadius:BorderRadius.circular(23)),
        child: Center(child:Tooltip(
          waitDuration: Duration(seconds: 0),
          showDuration: Duration(seconds: 2),
          padding: EdgeInsets.all(12),
          message: "About ToolTip",
          textStyle: TextStyle(color: Colors.red,height: 4),
          child: TextButton(child: Text("HoverHere"),
          onPressed: (){
            print("This is about tooltip");
          },
          ),
        ) ,) 
      ),
      )
      
      );
  }
}