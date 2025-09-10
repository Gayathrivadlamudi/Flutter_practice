import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:AlertBox1()));
}
class AlertBox1 extends StatefulWidget{
  @override
  _AlertBox1State createState()=>  _AlertBox1State();
  
}
class _AlertBox1State extends State<AlertBox1>{
  void _showdialoge(){
    showDialog(context: context, builder:(context){
        return AlertDialog(
          title: Text("Remainder"),
          content: Text("Just remainding you to work hard"),
          actions: [
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              print("you clicked OK 👍");
            }, child: Text("Ok 👍")
        ),
        ElevatedButton(onPressed: (){
          Navigator.pop(context);
          print("You clicked cancel ❌");
        }, child: Text("Cancel ❌"))
        ],
        );
    });
  }
    @override
    Widget build(BuildContext context){
      return Scaffold(
        appBar:AppBar(title: Text("this is about normal alert dialoge"),),
        body: Center(
          child: ElevatedButton(onPressed: (){
            _showdialoge();
          }, child: Text("AlertBox")),
        ),
      );
    }
}