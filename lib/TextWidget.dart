import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
void main(){
  runApp(TextWidget());
}
class TextWidget extends StatelessWidget{
  const TextWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        body:Column(
          children: [
        //this contianer about text and its styling
        Container(
           height:100.0,
        width:400.0,
        decoration: BoxDecoration(border: Border.all(color: Colors.black),
        ),
        margin: EdgeInsets.only(left: 4.0),
          child:
        Text("HI this is gayathri learning flutter 12345678939393rdfgadfdfdfdfdfdfdffdfdf123",
        // textDirection: TextDirection.ltr,

        //clip will do will cut the msg 
        // overflow: TextOverflow.clip,
        //if we remve softwrap the clip and fade both will not work becuase by default softwrap is true 
        softWrap: false,
        // overflow: TextOverflow.fade,
        // overflow: TextOverflow.visible,
        //ellipsis will keep dots at the end of text if the text is too long
        overflow: TextOverflow.ellipsis,
        maxLines: 4,
        //it increases the text size more we can give noScaling also textScaler: TextScaler.noScaling, 

        textScaler:TextScaler.linear(1.5),
        textWidthBasis: TextWidthBasis.longestLine,

        style: TextStyle(
          color: Colors.blueAccent,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'Roboto',
          letterSpacing: 5.0,
          wordSpacing: 5.0,
          shadows: [  
                Shadow(color: const Color.fromARGB(255, 1, 12, 31),
                 offset: Offset(1,5),
                  blurRadius:10)  
              ]  
        ),
         ),
      ),

      //this container about RichText where we can apply multiple  styles within the same text by using TextSpan and RichText
      Container(
        height: 100.0,
        width: 100.0,
        margin: EdgeInsets.only(top:9.0),
        padding: EdgeInsets.all(9),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
        ),
        child:RichText(
          text: TextSpan(
            text: "this",
            style: TextStyle(color: Colors.black),
            children: [
              TextSpan(
                text: "is about",
                style: TextStyle(
                  color: Colors.blue,
                )
              ),
              //WidgetSpan:That means you can mix text with icons, buttons, images, or any widget inline.
              WidgetSpan(child: Icon(Icons.favorite), //so by using WidgetSpan we can place icons ,buttons and other widgets where  can include in TEXT
              style: TextStyle(color: Colors.amber),),
              TextSpan(
                   //if we want apply tap gestures it is not possible on text so we need to use to TextSpan
                //
                text: "RichText",
                style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                ),
                //TapGesturesRecognizer is a class here we created a obje for that class and 
                //..onTap this is cascade operator this allows us to call methods immedietly after the creation of object
                recognizer: TapGestureRecognizer()
                ..onTap=(){
                  print("we clicked the RichText message");
                }
              )
            ]
            )
          ),
        )
        ]),
        
        ),
      );
     

  }
}