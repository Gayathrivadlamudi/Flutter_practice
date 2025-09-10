// by using buttons we can trigger an event
// this are part of materail design library
// we can apply theme on buttons we can include icons and text in buttons

// Buttons that support shape

// ElevatedButton → style: ElevatedButton.styleFrom(shape: ...)

// OutlinedButton → style: OutlinedButton.styleFrom(shape: ...)

// TextButton → style: TextButton.styleFrom(shape: ...)


// there are 8 types of buttons
//1)ElevatedButton:these are buttons used when we want shadow effects
//to do styles for ElevaetedButton we do style:and use use method called stylefrom

//2)TextButton:by default the text will not have border, just plain text which acts like button

// 3)OutlinedButton:this will have outline or border on background nothing we can style this using stylefrom

// 4)IconButton:this doesnt have any text only icons which acts as a button



import 'package:flutter/material.dart';
void main(){
    runApp(MaterialApp(
        home:ButtonsWidget()
    ));
}
class ButtonsWidget extends StatefulWidget{
    @override
    _ButtonsWidgetState createState()=>_ButtonsWidgetState();
}
class _ButtonsWidgetState extends State<ButtonsWidget>{
    @override
    Widget build(BuildContext context){
        return MaterialApp(
            home:Scaffold(
                body:Center(
                    child:Column(children: [
                      Padding(padding:EdgeInsets.all(25),
                      child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor:Colors.black,elevation:9.0,
                      shape:RoundedRectangleBorder(
                        side:BorderSide(color: Colors.red),
                      ) ),
                        onPressed: (){
                            print("you clicked on ElevatedButton");
                        },
                         child:Text("ElevatedButton",
                      style: TextStyle(color: Colors.white),),
                      ),
                     ),
                     Padding(padding: EdgeInsets.all(25),child: 
                     TextButton( 
                        style: TextButton.styleFrom(foregroundColor: Colors.black,
                        // shape:StadiumBorder(),
                        padding: EdgeInsets.all(23)),
                        child: Text("TextButton"),
                     onPressed: (){
                        print("This is TextButton");
                     },
                     )
                     ),
                     Padding(padding: EdgeInsets.all(25),
                     child:OutlinedButton(child: Text("OutlinedButton"),
                     onPressed: (){
                        print("Yoo clicked outlined button");
                     },
                     )),
                     Padding(padding: EdgeInsets.all(5),
                     child: IconButton(
                        onPressed: (){
                            print("This is ICONBUTTON");
                     }
                     , icon: Icon(Icons.favorite),
                     color: Colors.red,
                     iconSize: 23,
                     tooltip:"Like",
                     ),
                     
                     ),
                     FloatingActionButton(onPressed: (){
                        print("This is floatingActionButton");
                     },
                    
                     child:Icon(Icons.thumb_up,
                     color: Colors.red,),
                     backgroundColor: const Color.fromARGB(255, 239, 215, 213),
                     tooltip: "ok",
                     ),
                    PopupMenuButton<String>(
                        onSelected: (value){
                                print("you selected $value so we will procced with that");
                        },
                        itemBuilder: (BuildContext context){
                            return [
                                PopupMenuItem(
                                    value:"Create",
                                    child: Text("create"),),
                                PopupMenuItem(
                                    value:"Edit",
                                    child: Text("Edit")),
                                PopupMenuItem(
                                    value:"Delete",
                                    child:Text("Delete") ,)
                            ];
                        },
                    ),
                     PopupMenuButton<String>(
                        onSelected: (value) {
                            print("You selected $value");
                        },
                        itemBuilder: (BuildContext context) {
                            return [
                            PopupMenuItem(
                                value: "Edit",
                                child: Text("Edit"),
                            ),
                            PopupMenuItem(
                                value: "Delete",
                                child: Text("Delete"),
                            ),
                            PopupMenuItem(
                                value: "Share",
                                child: Text("Share"),
                            ),
                            ];
                        },
                        ),
                        InkWell(
                            onTap: (){
                                print("Image clicked!");

                            },
                            child:Image.network("https://picsum.photos/200"),
                        ),
                          InkWell(  
                splashColor: Colors.green,  
                highlightColor: Colors.blue,  
                child: Icon(Icons.ring_volume, size: 50),  
                          ),
                     
               ] )
            )
        )
        ,);
    }
}