import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:ListsWidget2()));
}
class ListsWidget2 extends StatefulWidget{
  @override
  _ListsWidget2State createState()=>_ListsWidget2State();
} 
class _ListsWidget2State extends State<ListsWidget2>{
  @override
  Widget build(BuildContext context){
      List<String> items=[
        "hi",
        "hello",
        "welcome",
        "good",
        "morning",
      ];
      return Scaffold(
        appBar: AppBar(title: Text("this is About Grid TExt"),),
        body: GridView.count(crossAxisCount: 3,
        children: 
          List.generate(items.length,(index){
            //so even if we keep the card in container it will ignore its properties as it decides the size
            //Expanded means the remaing space left will be given to the widet which is vertically
            return Container(
              width: 23,
              height: 23,
              child: Card(
              color: const Color.fromARGB(255, 157, 125, 7),
              child: Center(
                child: Text(items[index],style: TextStyle(fontSize: 14),),
              ),
            ));
          })
        ),
      );
  }
}