import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:AlertBox2()));
}
class AlertBox2 extends StatefulWidget{
  @override
  _AlertBox2State createState()=>_AlertBox2State();
}
class _AlertBox2State extends State<AlertBox2>{
  TextEditingController GoalController=TextEditingController();
  void _TextfieldAlert(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("TextFieldAlert"),
        content: Text("There is no shortCut to Success"),
        actions: [
          TextField(
            controller: GoalController,
            decoration: InputDecoration(
            labelText: "Enter Your GOAL",
          ),),
          Padding(padding: EdgeInsets.only(top:14),
          child:  ElevatedButton(
            
            onPressed: (){
            Navigator.pop(context);
            print("You will Achieve your ${GoalController.text} Goal when you maintain disciplane");
          }, child: Text("Submit 🦁")),),
        ],
      );
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("This is about TextField AlertBox"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          _TextfieldAlert();
        }, child:Text( "AlertBox")),

      ),
    );
  }
}