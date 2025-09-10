//A switch is a user interface button which is used to toggle between two states
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:SwitchWidget()));
} 
class SwitchWidget extends StatefulWidget{
  const SwitchWidget({super.key});
  @override
  _SwitchWidgetState createState()=>_SwitchWidgetState();
}
class _SwitchWidgetState extends State<SwitchWidget>{
  bool isSwitched=false;
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("This is about Switch Widget"),),
    body:Column(
      children: [
             Center(child: Switch(value: isSwitched, 
    onChanged: (value){
        setState(() {
          isSwitched=!isSwitched;
        });
    },
    activeColor: Colors.blue,
    inactiveThumbColor: Colors.grey,
    ),),
      SizedBox(height: 23,),
     isSwitched?Container(
      height: 200,
      width: 300,
      decoration: BoxDecoration(border: Border.all(color: Colors.blue,width: 2.3),
      borderRadius: BorderRadius.circular(23),
         color: Colors.lightGreen,),
     ):Container(
        height: 400,
        width: 300,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.green,width: 1.6),
          color: const Color.fromARGB(255, 28, 44, 57))
        ),
      ],
    )
    
    
    );
  }
}