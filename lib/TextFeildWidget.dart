import 'package:flutter/material.dart';
void main(){
  runApp(TextFeildWidget());
}
class TextFeildWidget extends StatefulWidget{
    const TextFeildWidget({super.key});
    @override
    _TextFeildWidgetState createState()=>_TextFeildWidgetState();
}
class _TextFeildWidgetState extends State<TextFeildWidget>{
  String pass="";
  TextEditingController controller=TextEditingController();
    @override
    Widget build(BuildContext context){
      return MaterialApp(
        home:Scaffold(
          appBar: AppBar(title: Text("This is about TextField"),
          backgroundColor: const Color.fromARGB(255, 117, 199, 237),
          ),

          //we can also get the value from text field by calling onChange button
          //onChange:(value){
          //we we call inside setState(){
          //newValue=value
          //}
          //} this method is automatically called by flutter framework

          //ANd by using Contrioller we can get the text 
          
          //The first padding is for all children widgets acts as content and full browser acts as box it is distance between box and child widgets
          body:Padding(padding: EdgeInsets.all(30),
          child:Column(children: [
            //here i used TextEditingController
            Padding(padding: EdgeInsets.all(20),
            child:  TextField(decoration: InputDecoration(
              labelText: "Username",
              border: OutlineInputBorder(),
            ),
            //this is used to add lines for textfield
            maxLines: 5,
            //macLength is used to increase the number of character a textfield can store so above 50 it will not take any extra character
            maxLength: 50,
            controller: controller,
          ),
          ),
          ElevatedButton(onPressed: (){
            print("this value retrived by TextEditingController ${controller.text}");
          }, child: Text("Get Value of user")),
          //for password i used onChange method to retrive the valu
          Padding(padding: EdgeInsets.all(20),
          child:TextField(
            obscureText:true,
            decoration: InputDecoration(
            labelText: "Password", 
             border: OutlineInputBorder(),
            ),
            //to retrive the password
            //here text is passed by TextField itself
            onChanged: (text){
              pass=text;
              print("current pass is $pass");
            },
          )
          ) ,
          Padding(padding:EdgeInsets.all(20),
          child:TextField(decoration: 
         InputDecoration(labelText: "addhar number",
         hintText: "Enter your adhhar Number",
         border: OutlineInputBorder()),
         
          )
          ),

          //so to style elevatedButton we use style named parameter and 
          //and we get space above the button because we used padding for text field know that why
          ElevatedButton(
            onPressed: (){
              print("This is sign up button pressesing");
            },
            style:ElevatedButton.styleFrom(backgroundColor: Colors.lightBlue),
             child: Text("Sign Up")),  ],)
          )
          
          
          
        //   Column(children: [ 
        //     TextField(decoration: InputDecoration(
        //     labelText: "UserName",
        //     hintText: "Enter your Name",
        //     border: OutlineInputBorder(),
        //     ),
        //   ),
        //   TextField(
        //     decoration: InputDecoration(
        //       labelText: "Password",
        //       hintText:"Enter Your Password",
        //       border: OutlineInputBorder(),
        //     ),
        //   )
        //  ],
        //   ),
          ),
      );
    }
}