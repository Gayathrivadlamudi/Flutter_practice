import "package:flutter/material.dart";
void main(){
  runApp(MaterialApp(home:stack()));
}
class stack extends StatefulWidget{
  @override
  _stackState createState()=>_stackState();
}
class _stackState extends State<stack>{
  @override
  Widget build(BuildContext context){
    return MaterialApp(home:
    Scaffold(
      body: Column(
        children: [
          Text("this is for loose"),
          Container(
            width:200,
            height: 200,
            margin:EdgeInsets.only(left:15),  
            color: Colors.grey,
            child: Stack(
              fit: StackFit.loose,
              clipBehavior: Clip.none,//it allows to overflow
              children: [
                Container(
                  width: 151,
                  height: 151,
                  color: Colors.red,
                ),
                Container(width: 100,
                height: 100,
                color: Colors.yellow,),
              ],
            ),
          ),
          SizedBox(height: 23,),
          Text("this is for expand"),
          Container(
            width: 200,
            height: 200,
            color: Colors.grey[300],
            child: Stack(
              fit: StackFit.expand, // children expand to fill parent
              children: [
                Container(color: Colors.green), // fills entire 200x200
              ],
            ),
          ),
          Text("this is for passthrough"),
          Container(
           width: 200,
            height: 200,
            color: Colors.grey[300],
            child: Stack(
              fit: StackFit.passthrough, //this does not change the size of children instead if we change its size explacilty
              children: [
                Container(color: Colors.green), // fills entire 200x200
              ],
            ),
          
      )],
      ),
    ));
  }
}