// //there are two types of 
// 1)FloatingActionButton
// 2)FloatingActionButton.extended

//floatingactionbutton this is circular button and it sticky it will not move above or below 
//floatingactionbutton.wxtende her we can add icon and label also


import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:FAB()));
}
class FAB extends StatefulWidget{
  @override
  _FABState createState()=>_FABState();
}
class _FABState extends State<FAB>{
  String msg="Yooo";
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:Scaffold(
      body: Column(
      
        children: [
          Text(msg),
         
        ],
      ),
      // floatingActionButton:  FloatingActionButton(onPressed:(){
      //       setState(() {
      //               msg="FloatingActionButton";
      //       });
    

      //     },
          
      //    child: Icon(Icons.navigation),
      //     ),

         floatingActionButton: FloatingActionButton.extended(onPressed: (){
            setState(() {
               msg="FloatingActionButton.extended";
            });
           
          },
           label:Text("FAB"),
          icon: Icon(Icons.add),),
      ),
    ) ;
  }
}