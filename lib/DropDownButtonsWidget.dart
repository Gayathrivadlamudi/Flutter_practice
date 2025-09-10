
// ["IAS","Engineer","Lawer","chef","Scinetist","Entrepenure"] → This is a List<String> of professions.
// .map((String profision) { ... })

// map() takes each element of the list and transforms it.

// Here, each String is converted into a DropdownMenuItem<String>.

// map() by default returns an Iterable, not a List.

// That’s why we use .toList() at the end, because DropdownButton (or DropdownButtonFormField) expects a List in the items property.


import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home:DropDownButtonsWidget(),
    ));
}
class DropDownButtonsWidget extends StatefulWidget{
  @override
  _DropDownButtonsWidget createState()=>_DropDownButtonsWidget();
}
class _DropDownButtonsWidget extends State<DropDownButtonsWidget>{
  String? str="Doctor";
  @override
  Widget build(BuildContext context){
    return MaterialApp(home:
    Scaffold(body:
    Center(
      child:Container(
          child: DropdownButton(
      value: str,
      // items: ["Doctor","IAS","Engineer","Lawer","chef","Scinetist","Entrepenure"].map((String profision){
      //   return DropdownMenuItem(
      //     value:profision,
      //     child: Text(profision));
      // }).toList(),
      //or
      items: const[
        DropdownMenuItem<String>(
          value: "Doctor",
        child:Text("Doctor")),
         DropdownMenuItem<String>(value: "IAS",
        child:Text("IAS")),
         DropdownMenuItem<String>(value: "Engineer",
        child:Text("Engineer")),
         DropdownMenuItem<String>(value: "Lawer",
        child:Text("Lawer")),
         DropdownMenuItem<String>(value: "chef",
        child:Text("chef")),
         DropdownMenuItem<String>(value: "Scientist",
        child:Text("Scientist")),
         DropdownMenuItem<String>(value: "Entrepenure",
        child:Text("Entrepenure")),

      ],
      
       onChanged: (String? newValue){
        setState(() {
          str=newValue;
        });
       }
       ),
      ))
      
    
       
    ), 
    );
  }
}
