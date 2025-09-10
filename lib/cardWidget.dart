//About card
//this is used to display the content in structured way the difference between container and card is that card have default designs like
//rounded corners and shadows 
//If we want to give width and height of the card we need to store it in container
//card have widgets of ListTile which have properties of title,subtitle,leading which is for icon
//if we want to align buttons in a row keep them in Row widget in these way they will be aligned horizanatly
//card also has margin where this is used to keep space between container and box
import 'package:flutter/material.dart';
void main(){
  runApp(
    MaterialApp(
      home:cardWidget())
  );
}
class cardWidget extends StatefulWidget{
  @override
  _cardWidgetState createState()=>_cardWidgetState();
}
class _cardWidgetState extends State<cardWidget>{
  @override
  Widget build(BuildContext context){
      return Scaffold(
        appBar: AppBar(title: Text("This is about CARD"),),
        body: Center(
          child: Column(
            
            children: [
            Container(
              width: 300,
              height: 180,
              margin: EdgeInsets.only(left:50, top:100,right:50),
              child:  Card(
                
          color: Colors.grey,
          child: Column(
                  mainAxisSize:MainAxisSize.min,
                  children: [
                    Padding(padding: EdgeInsets.all(14),
                    child:ListTile(
                        leading: Icon(Icons.album),
                        title: Text("Card Details"),
                        subtitle: Text("it has listtile ,title ,subtitle"),
                      ),),
                      SizedBox(height: 7,), 
                     Row(
                      
                      children: [
                        Padding(padding: EdgeInsets.only(left:23,right: 7),
                        child: ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                        print("YOO You are asking for cardetails right");
                      }, child: Text("CardDetails")),),
                     
                      ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                        print("YOO you argoantly ignoring the Details");
                      }, child: Text("No need"))
                     ],)
                  ],
                ),
         
            ),
        ),
            
        ElevatedButton(onPressed: (){
          print("this is it");

        }, child: Text("ElevatedButton"))
          ],),
        )
        
        
     
      );
  }
}