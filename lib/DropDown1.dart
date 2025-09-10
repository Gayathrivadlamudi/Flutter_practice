//We need DropdownWidgets
//and we need to select a value to display by deafult
//n
import 'package:flutter/material.dart';
//the main is the entry point
void main(){
  //runApps takes the widget and attach it to the screen
  runApp(MaterialApp(home:DropDown1()));
}
//so DropDown1 is stateful widget that is it has changeable state and this we can do that with setState
class DropDown1 extends StatefulWidget{
  @override
  _DropDown1 createState()=>_DropDown1();
}
class _DropDown1 extends State<DropDown1>{
  @override
  Widget build(BuildContext context){
    return MaterialApp(home: Scaffold(
      body:Text("HI"),
    ),);
  }
}