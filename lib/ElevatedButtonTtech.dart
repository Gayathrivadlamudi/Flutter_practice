import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(home:ElevatedButtonTtech()));
}
class ElevatedButtonTtech extends StatefulWidget{
  @override
  _ElevatedButtonTtechState createState()=>_ElevatedButtonTtechState();
}
class _ElevatedButtonTtechState extends State<ElevatedButtonTtech>{
  String msg="gElevatedButton";
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:Scaffold(
        body:Center(
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed:(){
                  print("this is elevated button");
                }
                
                , child: Text("MCB")),
                Text(msg),
                ElevatedButton(onPressed: _result, 
          onLongPress: (){
            setState((){
                msg="This is longpressed on a button";
            }
            );
          },
          child: Text("ElevatedButton"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          ),
          ],
            )
 
        ) ,
      ),);
  }
void  _result(){
      setState(() {
        if(msg.startsWith('G')){
          msg="the message starts with G";
        }
        else{
          msg="the message does not start with G";
        }
      });
  }
}