//A snackBar its a small message that displays on the bottom .It is temporary message that will disappears after some time automatically
//snakbar needs a Scaffold because the message displays inside the layout

//first it shows list of items
//And each item has a delete button
// so when the delte button is pressed the item will be delted from the list
//the snackBar will diplay a meesage and optionalyy user can undo deltaion
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:SnakBarWidget())); 
}
class SnakBarWidget extends StatefulWidget{
  @override
  _SnakBarWidgetState createState()=>_SnakBarWidgetState();
}
class _SnakBarWidgetState extends State<SnakBarWidget>{
  //it is for creating list manually
  // List<String> lists=[];
  // lists.add("List: 0");
  //or
   List<String> lists = [
    "List : 0",
    "List : 1",
    "List : 2",
    "List : 3",
    "List : 4",
    "List : 5",
    "List : 6",
  ];
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manual List with SnackBar")),
      body: ListView.builder( //this  automatically loops all the items from 0 to items-1
        itemCount: lists.length,
        itemBuilder:(context,index){
          return ListTile(
            title: Text(lists[index]),
             trailing: IconButton( //trailing means widget at the end
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                showSnackBar(context, index); // Step 2: Delete with SnackBar and context means refrence of the widget
              },
            ),
          );
        } ),
    );
  }
  void showSnackBar(BuildContext context,int index){
    //first need to store the item in a vairable so that we can restore it if we want it
    var deletedItem=lists[index];
    //Next we need to remove the list item
    setState(() {
      lists.removeAt(index);
    });
    //next we need to create an object for it
    SnackBar snackBar=SnackBar(content: Text("Item Deleted is $deletedItem"),
    action: SnackBarAction(label: "UNDO", 
    onPressed: (){
      setState(() {
        lists.insert(index, deletedItem);
    });
  }),
    );
//Snakbar:if we just create a snakbar without telling flutter where to show ,it wont appear because it needs place to overlay itseld on the scrren so we use scaffold
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
  

}