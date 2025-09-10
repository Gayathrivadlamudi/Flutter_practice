//TabBar is used to navigate to other content
//so first take 2 files so that they can sit in contetn
//By defaultContrillerTab it will link TabBar and children of TabViewbar

//A snackBar its a small message that displays on the bottom .It is temporary message that will disappears after some time automatically
//snakbar needs a Scaffold because the message displays inside the layout


import 'package:flutter/material.dart';
import './FirstTab.dart';
import './SecondTab.dart';
void main(){
  runApp(MaterialApp(home:TabBarWidget()
  ));
}
class TabBarWidget extends StatefulWidget{
  @override
  _TabBarWidgetState createState()=>_TabBarWidgetState();
} 
class _TabBarWidgetState extends State<TabBarWidget>{
  @override
  Widget build(BuildContext context){
    return MaterialApp(home:DefaultTabController(length: 2, 
    child: 
     Scaffold(
      appBar:AppBar(title: Text("This is about TabBar"),
      bottom:TabBar(tabs: [
        Tab(icon:Icon(Icons.phone),text:"Tab 1" ,),
        Tab(icon:Icon(Icons.alarm),text: "Tab 2",),
      ]),),
      body:TabBarView(children: [
        FirstScreen(),
        SecondScreen(),
      ]) ,
    ),),);
  }
}
// so we used TabBar inside it has named parameter called tabs which is list of widgets