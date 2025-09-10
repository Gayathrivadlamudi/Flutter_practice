import 'package:flutter/material.dart';
void main(){
  runApp(Simple2());
}
class Simple2 extends StatelessWidget{
  const Simple2({super.key});
  @override 
  Widget build(BuildContext context){
    return MaterialApp(
      home:Scaffold( 
        appBar:AppBar(title:Text("hi this is about scaffold "),),
        //it displays the main content in the scaffold
        body: Center(
          child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration:BoxDecoration(
                border:Border.all(
                  color:Colors.black,
                  width: 5.0,
                ),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(color: Colors.black,
                  offset: Offset(5.0,5.0)),
                ],
            
              ),
              transform: Matrix4.rotationZ(1),
              margin:EdgeInsets.only(left:25),
              padding:EdgeInsets.only(top:150),
               alignment: Alignment.center, //this will align all the child in that according to this alignment property 
              width: 300.0,
              height: 300.0,
                child:Text("Hello! this is container",
                textAlign: TextAlign.center,
                style:TextStyle(color: Colors.white)),
               ),
            Text("This is first text"),
            Text("This is second text"),
        ]
        ,)
      ),
      drawer:Drawer(backgroundColor: Colors.blue,
      child:ListView(
        children: [
          UserAccountsDrawerHeader(  
              accountName: Text("Abhishek Mishra"),  
              accountEmail: Text("abhishekm977@gmail.com"),  
              currentAccountPicture: CircleAvatar(  
                backgroundColor: Colors.orange,  
                child: Text(  
                  "A",  
                  style: TextStyle(fontSize: 40.0),  
                ),  
             
          // DrawerHeader(
          //   decoration:BoxDecoration(color:Colors.amber),
          //   child:Center( child:Text("This is Menue",
          //    textAlign: TextAlign.center,
          //    style:TextStyle(color:const Color.fromARGB(255, 5, 5, 5)))
          // ),
          ),),
          ListTile(leading: Icon(Icons.home,
          color:Colors.white,),
          title:Text("Home"),),
          ListTile(leading: Icon(Icons.settings
          ,color:Colors.white),
          title:Text("Settings"),),
          ListTile(leading: Icon(Icons.add,
          color:Colors.white),
          title:Text("Additional Settings"),
          )
        ],
      )
      ),
      floatingActionButton:FloatingActionButton(backgroundColor: const Color.fromARGB(255, 200, 171, 84),
      elevation: 18.0,
      child:Icon(Icons.add),
      onPressed:(){
        print("my button is floating");
      }
      ),
      backgroundColor: const Color.fromARGB(255, 242, 153, 153),
      persistentFooterButtons: [
          ElevatedButton(
            onPressed: () {
              print("Footer Button 1 pressed");
            },
            child: Icon(Icons.thumb_up, color: const Color.fromRGBO(225, 10, 10, 1)),
          ),
          ElevatedButton(
            onPressed: () {
              print("Footer Button 2 pressed");
            },
            child: Icon(Icons.thumb_down, color: const Color.fromARGB(255, 243, 11, 11)),
          ),
        ],
       bottomNavigationBar:BottomNavigationBar(items: [
        BottomNavigationBarItem(
          icon:Icon(Icons.home),
          label:"home"
          ),
        BottomNavigationBarItem(
          icon:Icon(Icons.search),
          label:"Search",
        ),
        BottomNavigationBarItem(
          icon:Icon(Icons.account_circle),
          label:"Profile",
        )
       ],)
      ),
       );
  }
}