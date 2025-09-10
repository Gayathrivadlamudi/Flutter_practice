import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:ListsWidget()));
}
class ListsWidget extends StatefulWidget{
  @override
  _ListsWidgetState createState()=>_ListsWidgetState();
}
class _ListsWidgetState extends State<ListsWidget>{
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(
      title: Text("This is about lists")),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Name"),
          ),
          ListTile(
            leading: Icon(Icons.email),
            title: Text("Email"),
          ),
          ListTile(
            leading:Icon(Icons.phone) ,
            title: Text("Phone"),
          )
        ],
      ),
      
      )
    ;
  }
}