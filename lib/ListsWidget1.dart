import 'package:flutter/material.dart';
void main(){
  runApp(
    
    MaterialApp(home:ListsWidget1(),
    debugShowCheckedModeBanner: false,)
    
    );
}
class ListsWidget1 extends StatefulWidget{
  @override
  _ListsWidget1State createState()=>_ListsWidget1State();
}
class _ListsWidget1State extends State<ListsWidget1>{

  var lists=List<String>.generate(14,(index)=>"The prodcut number is ${index}");
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("This is about dynamic listis using list.builder"),),
      body:ListView.builder(
        itemCount: lists.length,
        itemBuilder: (context,index){
          return ListTile(title: Text(lists[index]),
          );
        },
      )
    );
  }




  // var lists=List<String>.generate(11,(index)=>"Product ${index}");
  // @override
  // Widget build(BuildContext context){
  //   return Scaffold(appBar: AppBar(
  //     title: Text("This is about lists")),
  //     body:ListView.builder( //listView.builder it is constructor this is becuase we can give multiple lists without having fixed list
  //       itemCount:lists.length ,
  //       itemBuilder:(context,index){
  //        return ListTile(title: Text(lists[index],));
  //       } ),

      
  //     )
  //   ;
  // }
}