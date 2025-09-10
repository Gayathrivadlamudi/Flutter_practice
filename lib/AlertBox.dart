//AlertDialouge this is pop box where this shoes a message 
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:AlertBox()));
}
class AlertBox extends StatefulWidget{
  @override
  _AlertBoxState createState()=>_AlertBoxState();
}
class _AlertBoxState extends State<AlertBox>{
     void _showDilao(){
      showDialog(context: context, builder: (context){
        return AlertDialog(
          title:Text("AB"),
          content:Text("Are you sure That You Wnat to QUIT"),
          shape: CircleBorder(),
          actions: [
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              print("It is canceld");
            }, child: Text("cancel")),
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              print("Submitted");
            }, child: Text("ok"))
          ],
        );
      },
      );
    }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title: Text("Its about alert Dialouge"),),
      body: ElevatedButton(onPressed: (){
        _showDilao();

      }, child: Text("AlertBox")),

    );

  }
}
























// import 'package:flutter/material.dart';
// void main(){
//   runApp(MaterialApp(home:AlertBox()));
// }
// class AlertBox extends StatefulWidget{
//   @override
//   //this _means private know _AlertBox is the widget name and we need to add State
//   _AlertBoxState createState()=>_AlertBoxState();
// }
// class _AlertBoxState extends State<AlertBox>{
//   TextEditingController controller=TextEditingController();
//   void showDialogmethod(){
//       String contentOfBox=controller.text;
//       showDialog(context: context, 
//       builder:(BuildContext context){
//           return AlertDialog(
//             title:Text("You entered"),
//             content: Text(contentOfBox),
//             actions: [
//               TextButton(
//                 child:Text("Ok,Gotchaa!"),
//                 onPressed: (){
//                 Navigator.of(context).pop();
//               })
//             ],

//           );
//       }
//       );
//   }
//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       home:Scaffold(
//         appBar: AppBar(title: Text("About alert box"),
//         ),
//         body:Padding(padding: EdgeInsets.all(25),
//         child:Column(
//           children: [
//             TextField(
//               controller:controller,
//               decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               labelText: "Dialouge",
//               hintText: "Enter your dialouge",
//             ),),
//             ElevatedButton(onPressed: (){
//               showDialogmethod();
//               print("this is alert trigger button");
//             }, child: Text("seeResult")),
//           ],
//         ))
//       ),
//       );
     
//   }
// }