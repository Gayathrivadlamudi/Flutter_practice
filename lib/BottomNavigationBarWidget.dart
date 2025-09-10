import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(
    debugShowCheckedModeBanner:false,
    home:BottomNavigationBarWidget(),
  ));
}
class BottomNavigationBarWidget extends StatefulWidget{
  const BottomNavigationBarWidget({super.key});
  @override
  _BottomNavigationBarWidgetState createState()=>_BottomNavigationBarWidgetState();
}
class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget>{
  int _selectedItem=0;
  static const List<Widget> _widgetOptions=[
    Text("'Home page",style: TextStyle(color: Color.fromARGB(255, 246, 239, 174)),
     ),
     Text("search",style: TextStyle(color: Color.fromARGB(255, 138, 189, 231)),),
     Text("progile",style: TextStyle(color: Color.fromARGB(255, 171, 232, 173)),)
  ];
  void _onItemTaped(int index){
    setState((){
      _selectedItem=index;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(),
    backgroundColor: Colors.black,
    body: Center(child: _widgetOptions[_selectedItem]) ,
    bottomNavigationBar: BottomNavigationBar(items: [
      BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home",backgroundColor: Colors.pink),
      BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search",backgroundColor: Colors.pink),
      BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile",backgroundColor: Colors.pink),
    ],
    type: BottomNavigationBarType.shifting,
    currentIndex: _selectedItem,
    iconSize: 40,
    onTap: _onItemTaped,//we are passing the refrence of funtion so when ever user clicks this will call theis funtion by passing the index other wise it will execute the funtion dirently if we keep _onItemTapped() 
    ),
    
    );
  }
}