import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:ListsWidget3()));
}
class ListsWidget3 extends StatefulWidget{
  @override
  _ListsWidget3State createState()=>_ListsWidget3State();
} 
class _ListsWidget3State extends State<ListsWidget3>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("This is about horizantel list"),),
      body: Container(
        height: 150,
        margin: EdgeInsets.symmetric(horizontal: 12),
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            Container(width: 150,
            margin:  EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
                color: Colors.indigo,
            ),
              child: Center(
              child: Text("hi")),
            ),
             Container(width: 150,
             margin:  EdgeInsets.symmetric(horizontal: 12),
               decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
               color: const Color.fromARGB(255, 62, 70, 114),
            ),
              child: Center(
              child: Text("hi")),
            ),
             Container(width: 150,
             margin:  EdgeInsets.symmetric(horizontal: 12),
               decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),              
            color: const Color.fromARGB(255, 69, 181, 63),
            ),
              child: Center(
              child: Text("hi")),
            ),
             Container(width: 150,
             margin:  EdgeInsets.symmetric(horizontal: 12),
               decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
               color: const Color.fromARGB(255, 181, 63, 94),
            ),  
              child: Center(
              child: Text("hi")),
            ),
             Container(width: 150,
             margin:  EdgeInsets.symmetric(horizontal: 12),
               decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
               color: const Color.fromARGB(255, 181, 63, 167),
            ), 
             child: Center(
              child: Text("hi")),
            ),
             Container(width: 150,
             margin:  EdgeInsets.symmetric(horizontal: 12),
               decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: const Color.fromARGB(255, 155, 181, 63),
            ),
            )
          ],
        ),
      ),  
            );
  }
}
