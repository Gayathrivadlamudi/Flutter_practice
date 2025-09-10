//Grid view it is a Widget which shows the items in 2d array we can select them and get the details
//we can implement the gridview in the follow
//1)count
//2)builder
//3)Custom
//4)extent
//GridView Count
//here we know the size of grid so develpers can specify the fixed size of number of rows and columns
//It have some properties
// 1)crossAxisCount:It is used to specify the number of items in the columns
// 2)crossAxisSpacing:it used specify the space between each child item
// 3)mainAxisSpacing:it space between each List
// 4)padding:spacify space around the List
// scrollDirection:by default the scroll is vertical if we wan twe can keep horizanel also
// 5)reverse:It reverse the list 
// 6)physics: It is used to determine how the list behaves when the user reaches the end or the start of the widget while scrolling.
// 7)shrinkWrap :by default Scrollabe list takes full height so to take only necessary height we make shrinkWrap as true 

import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp
  (home:GridView1()));
}

class GridView1 extends StatelessWidget{
  @override
  Widget build( BuildContext  context){
    return GridView.count(crossAxisCount: 3,
    children: List.generate(
      items.length,(index){
        return Center(
          child: SelectData(choices: items[index]),
        );
         
      }
    ),
    );
  }
}









class Choice{
  const Choice(this.title,this.icon);
  //if we make the constructor as const then we need to make the fields as final and when we are creating an object it should be const
 final String title;
final  IconData icon;
}
List<Choice> items=[
  const Choice("Home", Icons.home),
  const Choice("Home", Icons.home),
  const Choice("Home", Icons.home),
  const Choice("Home", Icons.home),

];
class SelectData extends StatelessWidget{
  final Choice choices;
  //when we try to intilize the field in the constructor we need to give required
  const SelectData({super.key,required this.choices});
  @override
  Widget build(BuildContext context){
    return Card(
      color: Colors.amber,
      child: Center(child: Text("hello"),),
    );
  }

}
//THIS IS GRIDVIEW.BUILDER
// and alos if we dont have fized size of list and list may dynamically changes then we use builder
///in that we have gridDelegat which is used to arrange the items like specifying the space between items
///gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//   crossAxisCount: 2,
//   crossAxisSpacing: 4.0,
//   mainAxisSpacing: 4.0,
// ),
//THIS IS GRIDVIEW.EXTENT 
//INSTEAD of say we want this many items in a row by using crossaxisCount
//we will define the width of the item based on the width it will fit no.of items
// GridView.extent(
//   maxCrossAxisExtent: 150, // each tile’s max width
//   crossAxisSpacing: 10,    // horizontal gap
//   mainAxisSpacing: 10,     // vertical gap
//   children: List.generate(20, (index) {
//     return Container(
//       color: Colors.blue,
//       child: Center(child: Text("Item $index")),
//     );
//   }),
// )
