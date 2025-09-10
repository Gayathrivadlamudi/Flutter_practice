import 'package:flutter/material.dart';
void main(){
  runApp(const Simple1());
}
class Simple1 extends StatelessWidget{
  const Simple1({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:Scaffold(
        appBar:AppBar(
          title:Text("this is about icon"),
        ),
        body:
        Center(
          //this is for icons
          child: Icon(
            Icons.add,
            size:40,
            color: Colors.blue,
          ),
 // this is for button
            // child:ElevatedButton(
            //   onPressed: (){
            //     print("yoo you just clicked button");
            //     print("this is sample button");
            //     print(" ");
            //   },
            //   child:Text(
            //     "click me",
            //   )
            // )
          //this is for text


          // child:Text("hell this simple app",
          // style:TextStyle(
          //   fontWeight: FontWeight.bold,
          //   letterSpacing: 3.0,
          // ))
        )
      )
    );
  }
}
// if we do like this then textalign will consider only available width of the box so text take only some width so it will be on left top corner
// class Simple1 extends StatelessWidget{
//   const Simple1({super.key});
//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       home:Scaffold(
//         body:
//           Text("hell this simple app",
//           textAlign:TextAlign.center,)
//         )
      
//     );
//   }
// }