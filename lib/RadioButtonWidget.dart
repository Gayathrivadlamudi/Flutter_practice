//Radio button also holds boolean value.It allows user to choose only one option
//when we select any radio button it invokes the onChange() callback and it passes the value as parmater
//if both value and groupValue is same then it will be selected

import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:RadioButtonWidget()));
}
class RadioButtonWidget extends StatefulWidget{
  @override
  _RadioButtonWidgetState createState()=>_RadioButtonWidgetState();
}
class _RadioButtonWidgetState extends State<RadioButtonWidget>{
  String? SelectedValue;
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("This is about RadioButton",),),
    body: Column(
      children: [
        ListTile(
          title: Text("Radio Button1"),
          leading: Radio(
            value: "A",
             groupValue: SelectedValue,
              onChanged: (value){
                setState(() {
                  SelectedValue=value; //this button value is "A" and when selected value is also "A" then this button will be selected
                });
              }),
        ),
        ListTile(
          title: Text("Radio Button2"),
          leading: Radio(value: "B",
           groupValue:SelectedValue,
            onChanged: (value){
              setState((){
                SelectedValue=value;
              });
            }),
        ),
        ListTile(
          title: Text("Radio Button3"),
          leading: Radio(
            value: "C",
            groupValue: SelectedValue,
            onChanged: (value){
              setState((){
                SelectedValue=value;
              });
            },
          ),
        ),
         ListTile(
            title: Text("Radio Button4"),
            leading: Radio(
              value:"D" ,
              groupValue: SelectedValue,
              onChanged: (value){
                setState(() {
                  SelectedValue=value;
                });
              },),
          ),
          ListTile(title: Text("Radio Button5"),
          leading: Radio(
            value:"E",
            groupValue: SelectedValue,
            onChanged: (value){
              setState(() {
                SelectedValue=value;
              });
            },
          ),
          )
      ],
    ),
    
    );
  }
}